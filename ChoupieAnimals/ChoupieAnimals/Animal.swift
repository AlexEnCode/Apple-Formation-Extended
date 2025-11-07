//
//  Animal.swift
//  ChoupieAnimals
//
//  Created by apprenant74 on 23/10/2025.
//

import SwiftUI
import Observation

@Observable
class Animal {
    
    let id : UUID = UUID()
    let nom: String
    let image: String
    var backgroundColor: Color
    var isFav: Bool
    
    init(nom: String, image: String, backgroundColor: Color = .yellow, isFav: Bool = false) {
        self.nom = nom
        self.image = image
        self.backgroundColor = backgroundColor
        self.isFav = isFav
    }
}

@Observable
class AnimalStore {
    var animaux: [Animal] = [
        Animal(nom: "Cerf", image: "Cerf"),
        Animal(nom: "Chat", image: "Chat"),
        Animal(nom: "Chien", image: "Chien"),
        Animal(nom: "Grenouille", image: "Grenouille"),
        Animal(nom: "Lapin", image: "Lapin"),
        Animal(nom: "Lion", image: "Lion"),
        Animal(nom: "Panda", image: "Panda"),
        Animal(nom: "Singe", image: "Singe")
    
    ]
    
    func ajouterAnimal() {
        let nouvelAnimal = Animal(nom: "Sorry", image: "Sorry")
        animaux.append(nouvelAnimal)
    }
    
}
