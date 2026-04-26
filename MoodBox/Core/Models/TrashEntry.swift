//
//  TrashEntry.swift
//  MoodBox
//
//  Created by Anny Lee on 4/26/26.
//

import Foundation
import SwiftData

@Model
final class TrashEntry {
    var id: UUID
    var content: String
    var intensity: Int        // 1-5 (얼마나 빡쳤나)
    var createdAt: Date
    
    init(
        content: String,
        intensity: Int = 3
    ) {
        self.id = UUID()
        self.content = content
        self.intensity = intensity
        self.createdAt = .now
    }
}
