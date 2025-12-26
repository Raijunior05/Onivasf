struct itinerario: Hashable {
    var horario: String
    var ponto: String
    
}

import SwiftUI

struct itiner: View {
    var itinerarios = [
        itinerario(horario: "06:50", ponto: "UNIVASF CAMPUS CIÊNCIAS AGRÁRIAS"),
        itinerario(horario: "06:51", ponto: "BLOCOS DE SALAS CCA"),
        itinerario(horario: "06:53", ponto: "HOSPITAL VETERINÁRIO"),
        itinerario(horario: "06:55", ponto: "BLOCO ANTIGO (PONTO FINAL CCA)"),
        itinerario(horario: "06:56", ponto: "RESIDÊNCIA ESTUDANTIL CCA"),
        itinerario(horario: "07:00", ponto: "ENTRADA DO N2"),
        itinerario(horario: "07:03", ponto: "BR 407, EM FRENTE A IZABELA CONSTRUÇÕES"),
        itinerario(horario: "07:05", ponto: "ENTRADA DO BAIRRO QUATI"),
        itinerario(horario: "07:08", ponto: "AV. TRANSNORDESTINA - NUTIVA AGRO"),
        itinerario(horario: "07:10", ponto: "AV. TRANSNORDESTINA -  CARDOSO E LIMA CENTRO AUTOMOTIVO"),
        itinerario(horario: "07:12", ponto: "AV. TRANSNORDESTINA - POSTO DE COMBUSTÍVEL - BAIRRO PEDRA LINDA"),
        itinerario(horario: "07:18", ponto: "ESTRADA DA BANANA - CONDOMINIO MAIS VIVER"),
        
        itinerario(horario: "07:19", ponto: "ESTRADA DA BANANA - RESTAURANTE DONA BRANCA (PONTO DE ÔNIBUS)"),
        
        itinerario(horario: "07:20", ponto: "ESTRADA DA BANANA - DISTRIBUIDORA CAMALEÃO (PONTO DE ÔNIBUS)"),
        itinerario(horario: "07:23", ponto: "ABARÉ"),
        itinerario(horario: "07:24", ponto: "ACADEMIA I9 ( DO OUTRO LADO DA CANTEIRO DE OBRAS)"),
        itinerario(horario: "07:25", ponto: "DETRAN (PONTO NA AV. MONSENHOR - VIA PRINCIPAL)"),
        itinerario(horario: "07:28", ponto: "SUPERMERCADO G BARBOSA"),
        itinerario(horario: "07:30", ponto: "MINISTÉRIO PÚBLICO"),
        
        itinerario(horario: "07:40", ponto: "UNIVASF CAMPUS PETROLINA (PELO LADO DA REITORIA)"),
        itinerario(horario: "07:43", ponto: "SUPERMERCADO REGENTE(CENTRO)"),
        itinerario(horario: "07:50", ponto: "G BARBOSA JUAZEIRO"),
        itinerario(horario: "07:55", ponto: "UNIVASF JUAZEIRO")
    ]
    var body: some View {
        VStack{
            ZStack {
                Rectangle()
                    .ignoresSafeArea()
                    .frame(width: 400, height: 40)
                    .foregroundStyle(.bluevasf)
                HStack{
                    Spacer()
                    Text("ÔNIVASF")
                        .padding(20)
                        .padding(.leading,60)
                        .font(.title2)
                        .foregroundStyle(.white)
                        .bold()
                    Spacer()
                    Text("F")
                        .padding(20)
                        .font(.title2)
                        .foregroundStyle(.white)
                        .bold()
                }
            }
            Spacer()
            HStack{
                Text("Horário")
                    .bold()
                    .padding(.leading)
                    .font(.system(size: 15))
                
                Spacer()
                Text("Ponto de Embarque / Desembarque")
                    .bold()
                    .padding(5)
                    .font(.system(size: 15))
                    .offset(x: -10)
            }
            
            ScrollView{
                    ForEach(itinerarios, id: \.self){ e in
                        HStack{
                            Spacer()
                            Text(e.horario)
                                .frame(width: 45,height: 10,alignment: .leading)
                                .font(.system(size: 14))
                                .bold()
                            Spacer()
                            Text(e.ponto)
                                .frame(width: 260, height:70, alignment: .trailing)
                                .multilineTextAlignment(.trailing)
                                .font(.system(size: 14))
                                .padding(.horizontal)
                        Spacer()
                        }.overlay(RoundedRectangle(cornerRadius: 5)
                            .stroke(Color.bluevasf, lineWidth: 2))
                        .padding(.horizontal)
                }
                
            }
            
        }.ignoresSafeArea()
    }
}
    #Preview {
        itiner()
    }
