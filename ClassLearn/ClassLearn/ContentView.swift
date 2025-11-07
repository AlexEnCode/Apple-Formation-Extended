//
//  ContentView.swift
//  ClassLearn
//
//  Created by apprenant74 on 22/10/2025.
//

import SwiftUI

struct ContentView: View {
    
    let lion = Animal(name: "Lion", species: "Mammifère")
    let chat = Cat(name: "Chat", couleur: "Blanc et noir")
    
    @ObservedObject  var monCompte = BankAccount(balance: 1000)
    
    var body: some View {
        VStack(spacing: 20) {
            Text(lion.describe())
            Text(chat.describe())
            
            Text("Solde : \(monCompte.getBalance())€")
                .font(.headline)
            
            HStack(spacing: 20) {
                Button("Déposer 100€") {
                    monCompte.deposit(montant: 100)
                }
                
                Button("Retirer 200€") {
                    monCompte.withdraw(amount: 200)
                }
            }
          
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
