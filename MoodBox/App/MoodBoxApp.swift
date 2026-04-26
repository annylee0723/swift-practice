//
//  MoodBoxApp.swift
//  MoodBox
//
//  Created by Anny Lee on 4/26/26.
//

import SwiftUI
import SwiftData

@main
struct MoodBoxApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            TrashEntry.self,        // 👈 우리 모델로 교체
            TreasureEntry.self,     // 👈 두 개 등록
        ])
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false,
            cloudKitDatabase: .none  // 👈 추가! iCloud 동기화 OFF
        )

        do {
            return try ModelContainer(
                for: schema,
                configurations: [modelConfiguration]
            )
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
