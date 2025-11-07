//
//  AnimalButtonView.swift
//  ChoupieAnimals
//
//  Created by apprenant74 on 23/10/2025.
//

import Foundation
import SwiftUI


struct AnimalButtonView: View {
    
    @Bindable var animal: Animal
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(animal.backgroundColor)
                    .frame(width: 140, height: 140)
                    .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 3)
                
                Image(animal.image)
                    .resizable()
                    .scaledToFit()
                    .offset(y:-45)
                    .frame(width: 150, height: 150)
            }
            
            HStack(spacing: 4) {
                Text(animal.nom)
                    .font(.headline)
                    .foregroundColor(.primary)
                Button {
                    animal.isFav.toggle()
                } label: {
                    Image(systemName: animal.isFav ? "star.fill" : "star")
                        .foregroundColor(.yellow)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .frame(width: 140)
    }
}

#Preview {
    AnimalButtonView(animal: AnimalStore().animaux.first!)
        .environment(AnimalStore())
}
