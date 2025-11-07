//
//  HeathView.swift
//  WorkoutTime
//
//  Created by apprenant74 on 22/10/2025.
//

import SwiftUI
import WebKit

struct HeathView: View {
    
    
    @State private var temp1: Double = 25
    @State private var temp2: Double = 25
    @State private var temp3: Double = 25
    @State private var animate = false
    
    
    var body: some View {
  
        
        VStack{
            Spacer()
            ZStack {
                
                Image(systemName: "bolt.heart.fill")
                    .resizable()
                    .clipped()
                    .frame(width: 60, height: 60)
                    .foregroundStyle(Color.green)
                    .scaleEffect(animate ? 1 : 0.7)
                    .animation(
                        .spring(duration: 1).repeatForever(autoreverses: true),
                        value: animate
                    )
                    .onAppear {
                                   animate = true
                               }
        
                
                Circle()
                    .stroke(lineWidth: 30)
                    .frame(width: 300, height: 300)
                    .foregroundColor(.gray.opacity(0.5))
                Circle()
                    .trim(from: 0, to: temp1/100)
                    .stroke( style : StrokeStyle(
                        lineWidth: 25,
                        lineCap: .round)
                    )
                    .frame(width: 300, height: 300)
                    .foregroundColor(.red)
                
                
                Circle()
                    .stroke(lineWidth: 30)
                    .frame(width: 220, height: 220)
                    .foregroundColor(.gray.opacity(0.5))
                Circle()
                    .trim(from: 0, to: temp2/100)
                    .stroke( style : StrokeStyle(
                        lineWidth: 25,
                        lineCap: .round)
                    )
                    .frame(width: 220, height: 220)
                    .foregroundColor(.green)
                
                
                Circle()
                    .stroke(lineWidth: 30)
                    .frame(width: 140, height: 140)
                    .foregroundColor(.gray.opacity(0.5))
                Circle()
                    .trim(from: 0, to: temp3/100)
                    .stroke( style : StrokeStyle(
                        lineWidth: 25,
                        lineCap: .round)
                    )
                    .frame(width: 140, height: 140)
                    .foregroundColor(.blue)

            }
            
            
            
            Spacer()
            
            VStack {
                Text("Bouger")
                    .font(Font.title2)
                    .foregroundStyle(Color.white)
                HStack {
                    Text("Valeur : \(Int(temp1))")
                        .foregroundStyle(Color.white)
                    Slider(value: $temp1, in: 0...100, step: 1)
                        .tint(Color.red)
                        .padding()
                }
            }
            VStack {
                Text("Entrainer")
                    .font(Font.title2)
                    .foregroundStyle(Color.white)
                HStack {
                    Text("Valeur : \(Int(temp2))")
                        .foregroundStyle(Color.white)
                    Slider(value: $temp2, in: 0...100, step: 1)
                        .tint(Color.green)
                        .padding()
                }
            }
            VStack {
                Text("Lever")
                    .font(Font.title2)
                    .foregroundStyle(Color.white)
                HStack {
                    Text("Valeur : \(Int(temp3))")
                        .foregroundStyle(Color.white)
                    Slider(value: $temp3, in: 0...100, step: 1)
                        .tint(Color.blue)
                        .padding()
                }
            }
        }
        .background(Color(.black))
    }
}



#Preview {
    HeathView()
}
