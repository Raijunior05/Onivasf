//
//  API.swift
//  Onivasf
//
//  Created by Turma02-16 on 14/10/24.
//

import Foundation

class ViewModel: ObservableObject{
    @Published var buses: [CARRO] = [] //Precisa inicializar, mesmo vazio
    func fetch(){
        let task = URLSession.shared.dataTask(with: URL(string: "http://10.87.155.99:1880/leituraUNIVASF")!){data,_,error in//O underline significa que o dado não será usado
            do{
                self.buses = try JSONDecoder().decode([CARRO].self, from: data!)
            }catch{
                print(error)
            }
        }
        task.resume()
    }
}
