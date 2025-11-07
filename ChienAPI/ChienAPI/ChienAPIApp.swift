//
//  ChienAPIApp.swift
//  ChienAPI
//
//  Created by apprenant74 on 24/10/2025.
//

import SwiftUI
import SwiftData

@main
struct ChienAPIApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: ChienImage.self)
    }
}

#Preview {
    ContentView()

}

