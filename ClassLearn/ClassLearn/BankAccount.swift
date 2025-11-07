import SwiftUI
import Combine

class BankAccount : ObservableObject {
 
   @Published private var balance: Double

  // Constructeur
    init(balance: Double) {
        self.balance = balance
    }

    
    
    //  déposer de l'argent
    func deposit(montant: Double) {
        if montant > 0 {
            balance += montant
            print("Dépôt de \(montant)€ effectué. Nouveau solde : \(balance)€.")
        } else {
            print("Erreur : le montant du dépôt doit être positif.")
        }
    }

    //  retirer de l'argent
    func withdraw(amount: Double) {
        if amount <= 0 {
            print("Erreur : le montant du retrait doit être positif.")
        } else if amount <= balance {
            balance -= amount
            print("Retrait de \(amount)€ effectué. Nouveau solde : \(balance)€.")
        } else {
            print("Erreur : fonds insuffisants. Solde actuel : \(balance)€.")
        }
    }

    //  afficher le solde actuel
    func getBalance() -> Double {
        return balance
    }

    //  modifier le solde
    func setBalance(newBalance: Double) {
        balance = newBalance
        print("Suite à un incident technique, votre banque vous informe que votre compte a un nouveau solde de \(newBalance)€.")
    }
}
