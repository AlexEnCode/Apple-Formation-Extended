//
//  HeathView.swift
//  WorkoutTime
//
//  Created by apprenant74 on 22/10/2025.
//
import SwiftUI
import Charts

struct SwiftChartsView: View {
    @State private var temp1: Double = 25
    @State private var temp2: Double = 25
    @State private var temp3: Double = 25
    @State private var animate = false

    var body: some View {
        VStack {
            Spacer()
            
            ZStack {
           
                Image(systemName: "bolt.heart.fill")
                    .resizable()
                    .frame(width: 60, height: 60)
                    .foregroundStyle(Color.green)
                    .scaleEffect(animate ? 1 : 0.7)
                    .animation(.spring(duration: 1).repeatForever(autoreverses: true), value: animate)
                    .onAppear { animate = true }

          
                
                Chart {
                    SectorMark(
                        angle: .value("", temp1),
                        innerRadius: .fixed(120),
                        outerRadius: .fixed(150)
                    )
                    .foregroundStyle(.red)
                    
                    SectorMark(
                        angle: .value("", 100 - temp1),
                        innerRadius: .fixed(120),
                        outerRadius: .fixed(150)
                    )
                    .foregroundStyle(.gray.opacity(0.3))
                }
                .frame(width: 320, height: 320)
                .chartBackground { _ in Color.clear }

       
                Chart {
                    SectorMark(
                        angle: .value("", temp2),
                        innerRadius: .fixed(80),
                        outerRadius: .fixed(110)
                    )
                    .foregroundStyle(.green)
                    
                    SectorMark(
                        angle: .value("", 100 - temp2),
                        innerRadius: .fixed(80),
                        outerRadius: .fixed(110)
                    )
                    .foregroundStyle(.gray.opacity(0.3))
                }
                .frame(width: 240, height: 240)
                .chartBackground { _ in Color.clear }

           
                Chart {
                    SectorMark(
                        angle: .value("", temp3),
                        innerRadius: .fixed(40),
                        outerRadius: .fixed(70)
                    )
                    .foregroundStyle(.blue)
                    
                    SectorMark(
                        angle: .value("", 100 - temp3),
                        innerRadius: .fixed(40),
                        outerRadius: .fixed(70)
                    )
                    .foregroundStyle(.gray.opacity(0.3))
                }
                .frame(width: 160, height: 160)
                .chartBackground { _ in Color.clear }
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
        .background(Color.black)
   
        }
}

#Preview {
    SwiftChartsView()
}
