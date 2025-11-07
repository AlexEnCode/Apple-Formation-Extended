//
//  AddAnimalView.swift
//  ChoupieAnimals
//
//  Created by apprenant74 on 23/10/2025.
//

import SwiftUI

struct AddAnimalView: View {
    
    @Environment(AnimalStore.self) private var animalStore
    @Environment(\.dismiss) private var dismiss
    
    @State private var nom = ""
    @State private var image = ""
    
    var body: some View {
        Form {
            Section("Nom de l'animal") {
                TextField("Nom", text: $nom)
            }
            
            Section("Nom de l'image") {
                TextField("Image", text: $image)
                Text("Nom de l'image.")
                    .font(.footnote)
                    .foregroundColor(.gray)
            }
            
            Button("Ajouter") {
                guard !nom.isEmpty, !image.isEmpty else { return }
                let nouvelAnimal = Animal(nom: nom, image: image)
                animalStore.animaux.append(nouvelAnimal)
                dismiss()
            }
        }
        .navigationTitle("Ajouter un animal")
    }
}
