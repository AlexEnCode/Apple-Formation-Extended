//
//  FirstScreenView.swift
//  StepUp
//
//  Created by apprenant74 on 23/10/2025.
//
import SwiftUI

struct FirstScreenView: View {

    @Bindable var progress: Progress
    
    var body: some View {

 

        ZStack {
            RadialGradient(
                gradient: Gradient(colors: [Color.orange.opacity(0.9), Color.black]),
                center: .top,
                startRadius: 190,
                endRadius: 600
            )
            .ignoresSafeArea()
            
            VStack {
                Spacer()
                Spacer()
                
                Text("Mets à jour ta progression")
                    .font(.title.bold())
                    .foregroundColor(.white)
                
               
                Slider(value: $progress.value, in: 0...100, step: 1)
                    .tint(Color.orange)
                    .padding(.horizontal, 80)
                
                Text("\(Int(progress.value)) %")
                    .font(.title.bold())
                    .foregroundColor(.orange)
                
                Spacer()
                
              
                NavigationLink(destination: SecondScreenView()) {
                    Image(systemName: "swift")
                        .font(.system(size: 50))
                        .foregroundColor(.orange)
                        .opacity(0.9)
                }
                
                Spacer()
            }
        }
    }
}

