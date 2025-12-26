import SwiftUI
import MapKit

struct Tela_informacao: View {
    @StateObject var viewModel = ViewModel()
    @State var mut: [CLLocationCoordinate2D] = []
    var body: some View {
        NavigationStack{
            ZStack{
                VStack{
                    Rectangle().fill(.bluevasf).ignoresSafeArea()
                        .frame(height: 90)
                        .zIndex(-2)
                    //Text("Ônivasf")
                    Spacer()//.frame(height: 650)
                }
                
                VStack{
                    HStack{
                        Spacer().frame(width: 100)
                        Text("Ônivasf").padding().padding(.bottom)
                            .font(.system(size:40))
                            .foregroundColor(.white).bold()
                        Spacer()
                        Text("F").padding().font(.system(size:40)).padding(.bottom)
                            .foregroundColor(.white).bold()
                    }
                    //Image("itinerario")
                    Spacer().frame(height:600)
                }
                VStack{
                    Spacer()
                    HStack{
                        Spacer()
                        NavigationLink(destination: itiner()){
                            ZStack() {
                                    Image("itinerario")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 250)
                                Image("textura")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 250)
                                    VStack{
                                        Text("Itinerário").padding(.top,150).padding(.trailing,150)
                                            .foregroundColor(.white).bold()
                                            .font(.system(size:40))
                                        
                                    }
                                
                            }
                        }
                        Spacer()
                    }
                    
                    HStack{
                        Spacer()
                        
                        NavigationLink(destination: mapa(viewModel: viewModel)){
                            ZStack() {
                                Image("localization")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 250)
                                    .padding(.bottom,60)
                                Image("textura")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 250)
                                    .padding(.bottom,60)
                                    VStack{
                                        Text("Localização").padding(.top,100).padding(.trailing,100)
                                            .foregroundColor(.white).bold()
                                            .font(.system(size:40))
                                        
                                        
                                    }
                                    
                                
                            }
                        }
                        .onAppear() {
                            acrescentarCoordenada()
                        }
                            
                        Spacer()
                    }
                }//Fim VStack
//                VStack{
//                    HStack{
//                        Spacer()
//                        NavigationLink(destination:mapa()){
//                            Text("Localização").padding(.top,600).padding(.horizontal,30)
//                                .foregroundColor(.white).bold()
//                                .font(.system(size:40))
//                        }
//                    }
//                }
                
            }
        }
        .onAppear {
            viewModel.fetch()
        }
    }
    func acrescentarCoordenada() {
        mut.removeAll()
        for i in viewModel.buses {
            for j in i.rota {
                mut.append(CLLocationCoordinate2D(latitude: j.latitude, longitude: j.longitude))
            }
        }
    }
    
}


#Preview {
    Tela_informacao()
}
