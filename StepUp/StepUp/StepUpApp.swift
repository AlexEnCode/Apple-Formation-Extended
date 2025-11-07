//
//  StepUpApp.swift
//  StepUp
//
//  Created by apprenant74 on 23/10/2025.
//

import SwiftUI
@main
struct StepUpApp: App {
    
    @State private var progress = Progress()
  
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                SecondScreenView()
            }
            .environment(progress)
        }
    }
}

#Preview {
    NavigationStack {
        SecondScreenView()
    }
    .environment(Progress())
}
