//
//  TreasureEntry.swift
//  MoodBox
//
//  Created by Anny Lee on 4/26/26.
//

import Foundation
import SwiftData

@Model
final class TreasureEntry {
    var id: UUID
    var content: String
    var sparkleScore: Int     // 1-5 (얼마나 반짝이는 보물인지)
    var createdAt: Date
    
    init(
        content: String,
        sparkleScore: Int = 3
    ) {
        self.id = UUID()
        self.content = content
        self.sparkleScore = sparkleScore
        self.createdAt = .now
    }
}
