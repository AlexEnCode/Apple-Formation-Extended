//
//  ContentView.swift
//  ChienAPI
//
//  Created by apprenant74 on 24/10/2025.
//

import SwiftData
import SwiftUI

struct ContentView: View {
    @State private var imageURL: URL?
    @State private var isLoading = false
    @State private var errorMessage: String?

    var body: some View {
        VStack {
            Spacer()

            if isLoading {
                ProgressView("Chargement...")
                    .scaleEffect(1.5)
            } else if let url = imageURL {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                    case .success(let image):
                        image
                            .resizable()
                            .frame(width: 300, height: 300)
                            .background(Color.gray.opacity(0.1))  // petit fond
                            .clipShape(RoundedRectangle(cornerRadius: 24))
                            .shadow(radius: 8)
                    case .failure:
                        Text("Erreur de chargement")
                            .foregroundStyle(.red)
                    @unknown default:
                        EmptyView()
                    }
                }
            } else {
                Text("Appuie sur le bouton")
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
            }

            if let error = errorMessage {
                Text(error)
                    .foregroundStyle(.red)
                    .padding()
            }

            Button {
                Task { await fetchRandomDog() }
            } label: {
                Label("chien !!!!!", systemImage: "dog.fill")
                    .font(.title2.bold())
                    .padding(.horizontal, 32)
                    .padding(.vertical, 12)
                    .background(.blue)
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
            }
            .disabled(isLoading)

            Spacer()
        }
        .padding()
        .task {
            await fetchRandomDog()
        }
    }

    func fetchRandomDog() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        guard let url = URL(string: "https://dog.ceo/api/breeds/image/random")
        else {
            errorMessage = "URL invalide"
            return
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let http = response as? HTTPURLResponse,
                http.statusCode == 200
            else {
                errorMessage = "Erreur HTTP"
                return
            }

            struct DogAPIResponse: Decodable {
                let message: String
                let status: String
            }

            let decoded = try JSONDecoder().decode(
                DogAPIResponse.self,
                from: data
            )
            guard decoded.status == "success",
                let imgURL = URL(string: decoded.message)
            else {
                errorMessage = "Données API invalides"
                return
            }

            imageURL = imgURL
        } catch {
            errorMessage = "Erreur : \(error.localizedDescription)"
        }
    }
}

#Preview {
    ContentView()
}
