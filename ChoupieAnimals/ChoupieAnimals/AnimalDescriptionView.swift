//
//  AnimalDescriptionView.swift
//  ChoupieAnimals
//
//  Created by apprenant74 on 23/10/2025.
//

import SwiftUI

struct AnimalDescriptionView: View {
    
    @Bindable var animal: Animal
    
    let couleurs: [Color] = [.yellow, .red, .green, .blue]
    
    var body: some View {
        VStack {
            Image(animal.image)
                .resizable()
                .scaledToFit()
                .frame(width: 200, height: 200)
                .background(animal.backgroundColor)
                .clipShape(RoundedRectangle(cornerRadius: 24))
                
            
            Text(animal.nom)
                .font(.largeTitle)
                .bold()
            
            Button { animal.isFav.toggle()
            } label: {
                Label("",systemImage: animal.isFav ? "star.fill" : "star"       )
                    .font(.title)
                .foregroundColor(.yellow)}
        }
        
        
        HStack(spacing: 15) {
            ForEach(couleurs, id: \.self) { couleur in
                Circle()
                    .fill(couleur)
                    .frame(width: 40, height: 40)
                    .overlay(
                        Circle()
                            .stroke(animal.backgroundColor == couleur ? .black : .clear, lineWidth: 3)
                    )
                    .onTapGesture {
                        animal.backgroundColor = couleur
                    }
            }
        }
        
 
                .padding()
                .navigationTitle(animal.nom)

          
        }

}

#Preview {
AnimalDescriptionView(animal: AnimalStore().animaux.first!)
}
