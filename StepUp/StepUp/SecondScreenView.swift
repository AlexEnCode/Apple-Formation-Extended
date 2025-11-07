//
//  SecondScreenView.swift
//  StepUp
//
//  Created by apprenant74 on 23/10/2025.
//
import SwiftUI

struct SecondScreenView: View {

    @Environment(Progress.self) private var progress

    var body: some View {
        ZStack {
            RadialGradient(
                gradient: Gradient(colors: [Color.black, Color.orange]),
                center: .center,
                startRadius: 500,
                endRadius: 100
            )
            .ignoresSafeArea()

            VStack(spacing: 60) {
                Spacer()
                
                
                
                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.3), lineWidth: 15)
                        .frame(width: 160, height: 160)

                    Circle()
                        .trim(from: 0, to: CGFloat(progress.value / 100))
                        .stroke(Color.white, style: StrokeStyle(lineWidth: 15, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .frame(width: 160, height: 160)
                        .animation(.easeInOut, value: progress.value)

                    Text("\(Int(progress.value)) %")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.white)
                }

              
                
                
                NavigationLink(destination: FirstScreenView(progress: progress)) {
                    HStack {
                        Text("Mettre à jour")
                            .fontWeight(.semibold)
                        Image(systemName: "arrow.right")
                    }
                    .padding()
                    .frame(width: 200)
                    .background(Color.white.opacity(0.1))
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    )
                }

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .navigationTitle("Progression")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        SecondScreenView()
    }
    .environment(Progress())
}
