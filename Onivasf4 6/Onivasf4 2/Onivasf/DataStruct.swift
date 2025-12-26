//
//  DataStruct.swift
//  Onivasf
//
//  Created by Turma02-16 on 10/10/24.
//

import Foundation

struct posicao: Decodable{
    var latitude: Double
    var longitude: Double
}

struct CARRO: Decodable, Identifiable{
   let id: String
    var rota: [posicao]
}

struct onirotas:Identifiable{
    var id = UUID()
    var onibus: String
    var caminho: String
}

//struct ITINERARIO: Decodable, Hashable{//Como não colocamos todos os elementos da struct, tem que usar Decodable
//    var name:String?
//    var alternate_names:[String?]? //Acho que nesse caso não precisava ser String opcional
//    var yearOfBirth: Int?
//    var image: String?//A interrogacão indica que pode ser vazio
//}

