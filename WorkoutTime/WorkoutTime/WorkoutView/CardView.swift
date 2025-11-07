//
//  CardView.swift
//  WorkoutTime
//
//  Created by apprenant74 on 20/10/2025.
//

import Foundation
import SwiftUI

struct CardView: View {
    let workout: Workout
    
    var body: some View {
        
        ZStack(alignment: .bottomLeading){
            Image(workout.image)
                .resizable()
                .scaledToFill( )
                .frame(height : 160)
                .cornerRadius(16)
                .overlay(
                    LinearGradient(gradient: Gradient(colors: [Color.black.opacity(0.5), Color.clear]), startPoint: .bottom, endPoint: .top)
                        .cornerRadius(16)
                )
            
            VStack(alignment: .leading){
                Text(workout.category)
                    .font(.title.bold())
                    .foregroundStyle(.white)
                    .padding()
                    .background(Color.purple)
                    .opacity(0.7)
                    .cornerRadius(8)
                
                Text(workout.name)
                    .foregroundStyle(.white)
                
                Text("difficulté : \(workout.difficulty)")
                    .foregroundStyle(.white)
            }
            .padding(20)
            
        }
        .frame(maxWidth: .infinity, minHeight: 160)
        
    }
    
}

    #Preview{
        CardView(workout: workouts[0])
    }

