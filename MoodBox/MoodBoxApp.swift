//
//  MoodBoxApp.swift
//  MoodBox
//
//  Created by Anny Lee on 4/26/26.
//

import SwiftUI
import CoreData

@main
struct MoodBoxApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
