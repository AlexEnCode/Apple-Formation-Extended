//
//  WorkoutDetailView.swift
//  WorkoutTime
//
//  Created by apprenant74 on 20/10/2025.
//

import SwiftUI

struct WorkoutDetailView: View {
    let workout: Workout
    
    var body: some View {
        ScrollView{
            VStack(spacing: 20){
                ZStack {
                    Image(workout.image)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 240)
                        .clipped()
                        .overlay(
                            LinearGradient(gradient: Gradient(colors: [Color.black.opacity(0.5), Color.clear]), startPoint: .bottom, endPoint: .top))
                        .cornerRadius((16))
                        .padding()
                }
                    VStack(alignment: .leading, spacing: 16){
                        Text(workout.name)
                            .foregroundStyle(.white)
                        HStack{
                            Text("Categorie:")
                                .foregroundStyle(.gray)
                            Text(workout.category)
                                .foregroundStyle(.purple)
                                .font(.title3.bold())
                        }
                        HStack{
                            Text("Difficulty:")
                                .foregroundStyle(.gray)
                            Text(workout.difficulty)
                                .foregroundStyle(.purple)
                                .font(.title3.bold())
                        }
                    
                        
                        Divider()
                            .background(Color.gray.opacity(0.9))
                        Text(workout.description)
                            .font(.body)
                            .foregroundStyle(.white)
                            .multilineTextAlignment(.leading)
                            .padding(.top, 8)
                        
                    }
                
                    .padding()
                    .background(RoundedRectangle(cornerRadius: 16)
                        .fill(Color.gray.opacity(0.3)))
                    .padding()
                    
                    Spacer()
                }
               
            
            .padding(.bottom)
        }
    }
}

#Preview {
    WorkoutDetailView(workout: workouts[0])
}
