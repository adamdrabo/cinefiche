//
//  CineficheApp.swift
//  Cinefiche
//
//  Created by Drabo Adam Abdoul-Karim on 2026-08-06.
//

import SwiftUI
import CoreData

@main
struct CineficheApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            SplashView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .preferredColorScheme(.dark)
                .tint(.yellow)
        }
    }
}
