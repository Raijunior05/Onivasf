//
//  Tela_rotas.swift
//  Onivasf
//
//  Created by Turma02-16 on 09/10/24.
//

import SwiftUI
import MapKit
struct Tela_rotas: View {
    @State var selected = "Juazeiro"
    @StateObject var busoes = ViewModel()
//    @State var teste: CARRO={CARRO(id:"F",percurso: [PLANO(hora: "16:30", parada: "TEMPORARIO")])}()
//    @State var teste2: [CARRO] = [
//        CARRO(id:"F",percurso: [PLANO(hora: "16:30", parada: "UNIVASF")]),
//        CARRO(id:"I",percurso: [PLANO(hora: "17:00", parada: "Cantinho")]),
//        CARRO(id:"O",percurso: [PLANO(hora: "19:30", parada: "Praça")])
//    ]//Infelizmente nessa parte não como inicializar variáveis de forma que elas dependam de outras variáveis
    @State var rotesAtivas: [onirotas] = [onirotas(onibus: "F",caminho: "CCA - PETROLINA - JUAZEIRO"),onirotas(onibus: "G",caminho: "CCA  - JUAZEIRO"),onirotas(onibus: "I",caminho: "CCA - PETROLINA  - JUAZEIRO"),onirotas(onibus: "C",caminho: "CCA - PETROLINA  - JUAZEIRO")]
    @State var rotesInativas: [onirotas] = [
            onirotas(onibus: "E",caminho: "CCA - PETROLINA - JUAZEIRO"),onirotas(onibus: "D",caminho: "CCA  - PETROLINA - JUAZEIRO"),onirotas(onibus: "H",caminho: "CCA - PETROLINA  - JUAZEIRO"),onirotas(onibus: "A",caminho: "CCA - PETROLINA  - JUAZEIRO")
        ]
    @State var tempo=Date() //Pega a data e hora atual
    static let stackDateFormat: DateFormatter = {
            let formatter = DateFormatter()
            formatter.dateFormat = "E, HH:mm"
            return formatter
        }()
    var body: some View {
        NavigationStack{
            ZStack{
                ScrollView{
                    VStack{
                        Spacer().frame(height:180)
                        HStack{
                            VStack{
                                Spacer().frame(height: 30)
                                Text("Rotas ativas:").padding(.horizontal).padding(.top,10)
                            }
                            Spacer()
                        }
                      //  for i in 0..<busões.buses[0].rota.count{
                       // Text("\(busoes.buses.count)")
                        ForEach(rotesAtivas) { b in
                  
                            NavigationLink(destination:Tela_informacao()){
                                HStack{
                                    Text("\(b.onibus)")
                                        .font(.system(size: 40)).bold()
                                        .foregroundStyle(.white)
                                        .padding(5)
                                    Spacer()
                                    Text("\(b.caminho)")
                                        .foregroundStyle(.white)
                                        .padding(5)
                                }.background(.blue)
                                    .padding(.vertical,0.5).cornerRadius(7)
                                    .padding(.horizontal, 20)
                                //.frame(maxHeight:100)
                            }
                       
                        }
                        //}
                        //Text("\(teste.percurso[0].parada)")
                        //Spacer().frame(height: 400)
                    }
                //.frame(maxHeight:900)//.zIndex(-10)
                    //Spacer()
                HStack{
                        Text("Rotas inativas:")
                            .padding(.top,60).padding(.horizontal)
                    Spacer()
                }
                
   
                //ScrollView{
                    VStack{
                        //Spacer().frame(height:500)
                      //  for i in 0..<busões.buses[0].rota.count{
                       // Text("\(busoes.buses.count)")
                        ForEach(rotesInativas) { b in
                          //  VStack{
                                HStack{
                                    
                                    Text("\(b.onibus)").foregroundColor(.black)
                                        .font(.system(size: 40)).bold().padding(5)
                                    Spacer()
                                    Text("\(b.caminho)").foregroundColor(.black).padding(5)
                                }
                                // Spacer().frame(height:200)
                                .overlay(RoundedRectangle(cornerRadius: 5)).background(.gray).foregroundStyle(.clear).padding(.vertical,0.5).cornerRadius(7).padding(.horizontal, 20)
                                //.frame(maxHeight:100)
                                //Spacer().frame(height:200)
                           // }
                        }
                        //}
                        //Text("\(teste.percurso[0].parada)")
                        Spacer().frame(height: 200)
                    }
                }
                .navigationBarTitle("", displayMode: .inline)
                
                VStack{
                    Rectangle().fill(.bluevasf)//.ignoresSafeArea()
                        .frame(height: 200)
                        .zIndex(-2)
                    Spacer()//.frame(height: 650)
                }
                VStack{
                    Spacer()
                    //                VStack{
                    //                    Spacer().frame(height:80)
                    //                    HStack{
                    //                        HStack(alignment:.center){
                    //                            Spacer()//.frame(width:150)
                    //                            Text("\(selected)").bold()//.padding(.horizontal)
                    //                                .multilineTextAlignment(.center)
                    //                            Spacer()
                    //                            }
                    //                        Spacer()
                    //                        Image("Logovasf2")
                    //                        .resizable()
                    //                        .scaledToFit()
                    //                        .padding(.horizontal)
                    //
                    //                    }
                    //                }
                    HStack {
                        VStack{
                            Image("Logovasf 3")
                                .resizable()
                                .frame(alignment: .center)
                                .frame(width: 100,height: 35)
                                .padding(.leading,140).padding(.top,38)
                            Spacer()
                        }
                        Spacer()
                        VStack{
                            Text("\(selected)").bold()
                        //.padding(.top,50)
                            .foregroundStyle(.white)
                            .font(.title2)
                        
                            .padding(.horizontal)
                        .padding(.top,10)
                    }
                    }
                    .padding(.top, 80)
                    
                    Spacer()
                        .frame(height: 750)
                }
                
                
                
                
                
                VStack{
                    Spacer().frame(height: 750)
                    ZStack{
                        Rectangle().fill(.bluevasf).ignoresSafeArea()
                            .frame(height: 100)
                            .zIndex(-1)
                        Image("Logovasf2").resizable().scaledToFit().frame(height: 50)
                            .padding(.vertical,70)
                            .zIndex(3)
                    }
                }
            }
        } .navigationViewStyle(StackNavigationViewStyle()).onAppear(){
            busoes.fetch()
        }
    }
}

#Preview {
    Tela_rotas()
}
