//
//  WorkoutListView.swift
//  WorkoutTime
//
//  Created by apprenant74 on 20/10/2025.
//

import SwiftUI


struct WorkoutListView: View {
 
    
    var body: some View {
        
        NavigationStack {
            ScrollView {
                VStack{
                    
                    ForEach(workouts) { workout in
                        NavigationLink(destination: WorkoutDetailView(workout: workout)){
                            CardView(workout: workout)
                    }
                
                }
            }
                .padding()
        }

            .navigationTitle("Workout")

        }
        .tint(.purple)
    }
}

#Preview {
    WorkoutListView()
}
