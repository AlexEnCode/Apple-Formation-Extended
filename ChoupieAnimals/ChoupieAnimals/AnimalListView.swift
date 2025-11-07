//
//  NavigationView.swift
//  ChoupieAnimals
//
//  Created by apprenant74 on 23/10/2025.
//


import SwiftUI

struct AnimalListView: View {
    
    @Environment(AnimalStore.self) private var animalList
   
    @State private var searchText = ""

    var filteredAnimals: [Animal] {
        if searchText.isEmpty {
            return animalList.animaux
        } else {
            return animalList.animaux.filter { $0.nom.localizedCaseInsensitiveContains(searchText) }
        }
    }

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationStack {
            if filteredAnimals.isEmpty {
                VStack(spacing: 20) {
                    Spacer()
                    Image("sorry")
                        .resizable()
                        .frame(width: 120, height: 120)
                    Text("Pas d'animaux")
                        .font(.headline)
                    Text("Ajoutez des animaux à votre collection.")
                        .foregroundColor(.gray)
                        .font(.subheadline)
                    
                    NavigationLink {
                        AddAnimalView()
                    } label: {
                        Circle()
                            .fill(Color.yellow)
                            .frame(width: 50, height: 50)
                            .overlay(
                                Image(systemName: "plus")
                                    .font(.title)
                                    .foregroundColor(.white)
                            )
                    }
                    Spacer()
                }
                .padding()
                .navigationTitle("Animaux")
            } else {
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 20) {
                        ForEach(filteredAnimals, id: \.id) { animal in
                            NavigationLink(destination: AnimalDescriptionView(animal: animal)) {
                                AnimalButtonView(animal: animal)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                }
                .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always))
                .navigationTitle("Animaux")
            }
        }
    }
}

#Preview {
    AnimalListView()
        .environment(AnimalStore())
}


