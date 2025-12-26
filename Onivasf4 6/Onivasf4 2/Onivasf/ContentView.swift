//
//  ContentView.swift
//  Onivasf
//
//  Created by Turma02-16 on 09/10/24.
//

import SwiftUI

struct ContentView: View {
    @State var locais = ["Juazeiro","Petrolina","CCA"]//Talvez seja necessário mudar pra um struct
    var body: some View {
        NavigationStack{
        VStack(spacing: 0) {
            Text("Ônivasf")
                .font(.system(size: 60)).bold().padding(.top)
            //VStack(spacing: 10){
            Image("Logovasf")
                .resizable().scaledToFit()
                .frame(height: 20)
                .padding(.top)
            // }
            Image("OnivasfLogo")
                .resizable()
                .scaledToFit()
                .frame(height:280)
                .padding(.top)
                
            Spacer()
        }
        VStack{
            Text("Escolha seu destino:")
                .font(.system(size: 30)).bold()
            ForEach(locais,id:\.self){l in
                NavigationLink(destination: Tela_rotas(selected: l)){
                    Text(l).font(.system(size: 30))
                        .frame(width: 200,height: 30)
                }.buttonStyle(.borderedProminent).controlSize(.regular).tint(.bluevasf)//.padding(.vertical).frame(height: 300)
            }//O botão de voltar está com uma cor e posição ruim
            
            Spacer()
        }
        }.accentColor(.white)//Muda a cor do botão back, pra mudar a posição daria muito mais trabalho
    }
}

#Preview {
    ContentView()
}
