//
//  mapa.swift
//  Onivasf
//
//  Created by Turma02-16 on 10/10/24.
//

import SwiftUI
import MapKit
import CoreLocation
struct pontos: Identifiable {
    let id = UUID()
    let nome: String
    let cord: CLLocationCoordinate2D
}

struct mapa: View {
    @State var location = [pontos(nome: "CCA" , cord: CLLocationCoordinate2D(latitude: -9.321771, longitude:  -40.547411)),pontos(nome: "G Barbosa", cord: CLLocationCoordinate2D(latitude: -9.413072 , longitude:  -40.506513 )),pontos(nome: "Supermercado Regente", cord: CLLocationCoordinate2D(latitude: -9.395395, longitude: -40.502290)),pontos(nome: "UNIVASF CAMPUS PETROLINA (PELO LADO DA REITORIA)", cord: CLLocationCoordinate2D(latitude: -9.390841, longitude: -40.493943)),pontos(nome: "MINISTÉRIO PÚBLICO", cord: CLLocationCoordinate2D(latitude: -9.397213 , longitude:  -40.492394)),pontos(nome: "SUPERMERCADO G BARBOSA", cord: CLLocationCoordinate2D(latitude: -9.389759 , longitude:  -40.488968)),pontos(nome: "ACADEMIA I9 ( DO OUTRO LADO DA CANTEIRO DE OBRAS)", cord: CLLocationCoordinate2D(latitude: -9.376597 , longitude:  -40.496325)),pontos(nome: "ABARÉ", cord: CLLocationCoordinate2D(latitude: -9.377604 , longitude:  -40.502017)),pontos(nome: "ESTRADA DA BANANA - RESTAURANTE DONA BRANCA (PONTO DE ÔNIBUS)", cord: CLLocationCoordinate2D(latitude: -9.366925, longitude: -40.514771)),pontos(nome: "ESTRADA DA BANANA - CONDOMINIO MAIS VIVER", cord: CLLocationCoordinate2D(latitude: -9.362400, longitude: -40.515888)),pontos(nome: "AV. TRANSNORDESTINA - POSTO DE COMBUSTÍVEL - BAIRRO PEDRA LINDA", cord: CLLocationCoordinate2D(latitude: -9.355760, longitude: -40.518131)),pontos(nome: "AV. TRANSNORDESTINA -  CARDOSO E LIMA CENTRO AUTOMOTIVO", cord: CLLocationCoordinate2D(latitude: -9.365915, longitude: -40.528555)),pontos(nome: "ENTRADA DO BAIRRO QUATI", cord: CLLocationCoordinate2D(latitude: -9.374879, longitude: -40.537562)),pontos(nome: "BR 407, EM FRENTE A IZABELA CONSTRUÇÕES", cord: CLLocationCoordinate2D(latitude: -9.362191, longitude: -40.545578)),pontos(nome: "ENTRADA DO N2", cord: CLLocationCoordinate2D(latitude: -9.336272 , longitude:  -40.560844))]
    @ObservedObject var viewModel : ViewModel
    @State var pos = MapCameraPosition.region(MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: -9.394776, longitude: -40.496490), span: MKCoordinateSpan(latitudeDelta: 0.025, longitudeDelta: 0.025)))
    
    @State var mut: [CLLocationCoordinate2D] = []
    @State private var currentIndex = 0
    @State var show: Bool = false
    var chegada : String = "Chegada"
    var saida : String = "Saída"
    @State var coord1: CLLocationCoordinate2D = CLLocationCoordinate2D(latitude: -9.321771, longitude: -40.547411)
    var body: some View {
        ZStack{
            VStack{
                Map(position: $pos) {
                    ForEach(location){item in
                        Annotation(item.nome,coordinate:item.cord){
                            Image(systemName: "flag.fill")
                                .resizable()
                                .foregroundColor(.yellow)
                                .frame(width: 30,height: 30)
                            
                        }
                        Annotation( saida , coordinate:CLLocationCoordinate2D(latitude:-9.321771, longitude: -40.547411)){
                            Image(systemName: "mappin.and.ellipse")
                                .resizable()
                                .foregroundColor(.red)
                                .frame(width: 50,height: 50)
                            
                        }
                        Annotation(chegada,coordinate:CLLocationCoordinate2D(latitude: -9.411554, longitude: -40.513368)){
                            Image(systemName: "mappin.and.ellipse")
                                .resizable()
                                .foregroundColor(.red)
                                .frame(width: 50,height: 50)
                            
                        }
                        Annotation("Ônibus",coordinate: coord1){
                            Image(systemName: "bus")
                                .resizable()
                                .foregroundColor(.black)
                                .frame(width: 40,height: 40)
                            
                        }
                        
                        MapPolyline(coordinates: mut)
                            .stroke(.blue, lineWidth: 5)
                    }
                        
                        
                    }.onAppear(){
                        print(mut)
                        startMovingPoint()
                        mut.removeAll()
                        for i in viewModel.buses {
                            for j in i.rota {
                                mut.append(CLLocationCoordinate2D(latitude: j.latitude, longitude: j.longitude))
                            }
                        }
                        
                        
                    }
                    .ignoresSafeArea()
                }
                VStack{
                    Spacer()
                    HStack{
                        Spacer()
                        Image(systemName: "paperplane.fill")
                            .frame(width: 65,height: 65)
                            .background(Color.yellow)
                            .clipShape(Circle())
                            .padding()
                            .onTapGesture {
                                show.toggle()
                            }
                            .sheet(isPresented: $show){
                                
                                ChatView()
                            }
                    }
                }
            }
        
            
        
    }
    func startMovingPoint() {
        Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { timer in
                if currentIndex < mut.count {
                    coord1 = mut[currentIndex]
                    pos = MapCameraPosition.region(MKCoordinateRegion(center: coord1, span: MKCoordinateSpan(latitudeDelta: 0.025, longitudeDelta: 0.025)))
                    currentIndex += 1
                } else {
                    timer.invalidate()
                }
            }
        }
    
}
struct Message: Identifiable {
    let id = UUID()
    let content: String
    let isSentByUser: Bool
}
class ChatViewModel: ObservableObject {
    @Published var messages: [Message] = []
    @Published var newMessage: String = ""
    
    // Lista de mensagens simuladas de outros usuários
    private let simulatedMessages = [
        "tá trocando o pneu aqui",
        "rapaz, tá dificil aqui",
        "segue o lider"
    ]
    
    private var simulatedMessageIndex = 0

    func sendMessage() {
        guard !newMessage.isEmpty else { return }
        let message = Message(content: newMessage, isSentByUser: true)
        messages.append(message)
        
        // Limpa a nova mensagem após um pequeno atraso para garantir que a UI atualize corretamente
        DispatchQueue.main.async {
            self.newMessage = ""
        }
        
        simulateOtherUserResponse()
    }

    
    private func addSimulatedMessages() {
        for content in simulatedMessages {
            let message = Message(content: content, isSentByUser: false)
            messages.append(message)
        }
    }
    
    private func simulateOtherUserResponse() {
        // Verifica se ainda há mensagens simuladas disponíveis
        guard simulatedMessageIndex < simulatedMessages.count else { return }
        
        let messageContent = simulatedMessages[simulatedMessageIndex]
        let message = Message(content: messageContent, isSentByUser: false)
        messages.append(message)
        
        // Incrementa o índice para a próxima mensagem na próxima interação
        simulatedMessageIndex += 1
    }


}
struct ChatView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel1 = ChatViewModel()
    

        var body: some View {
            VStack {
                List(viewModel1.messages) { message in
                            HStack {
                                if message.isSentByUser {
                                    Spacer()
                                    Text(message.content)
                                        .padding(10)
                                        .background(Color.yellow) // Altere aqui para a cor desejada
                                        .foregroundColor(.white)
                                        .cornerRadius(10)
                                        .frame(maxWidth: 300, alignment: .trailing)
                                } else {
                                    Text(message.content)
                                        .padding(10)
                                        .background(Color.gray.opacity(0.5)) // Altere aqui para a cor desejada
                                        .foregroundColor(.black)
                                        .cornerRadius(10)
                                        .frame(maxWidth: 300, alignment: .leading)
                                    Spacer()
                                }
                            }
                        }

                        HStack {
                            TextField("Digite sua mensagem...", text: $viewModel1.newMessage, onCommit: {
                                                viewModel1.sendMessage()
                                            })
                                            .textFieldStyle(RoundedBorderTextFieldStyle())
                                .padding()

                            Button(action: {
                                viewModel1.sendMessage()
                            }) {
                                Text("Enviar")
                                    .foregroundColor(.yellow) // Altere aqui para a cor desejada
                            }
                            .padding()
                        }
                    }
                    .navigationTitle("Chat")
                }
            }


#Preview {
    Tela_informacao()
}




