//
//  EntryService.swift
//  MoodBox
//
//  Created by Anny Lee on 4/26/26.
//

import Foundation
import SwiftData

@MainActor
struct EntryService {
    let modelContext: ModelContext
    
    // MARK: - Trash 관련
    
    /// 새 쓰레기(부정 감정) 추가
    func addTrash(content: String, intensity: Int = 3) {
        let newTrash = TrashEntry(
            content: content,
            intensity: intensity
        )
        modelContext.insert(newTrash)
    }
    
    /// 특정 쓰레기 삭제
    func deleteTrash(_ trash: TrashEntry) {
        modelContext.delete(trash)
    }
    
    // MARK: - Treasure 관련
    
    /// 새 보물(긍정 경험) 추가
    func addTreasure(content: String, sparkleScore: Int = 3) {
        let newTreasure = TreasureEntry(
            content: content,
            sparkleScore: sparkleScore
        )
        modelContext.insert(newTreasure)
    }
    
    /// 특정 보물 삭제
    func deleteTreasure(_ treasure: TreasureEntry) {
        modelContext.delete(treasure)
    }
    
    // MARK: - 일괄 작업
    
    /// 모든 쓰레기와 보물 삭제
    func deleteAll(trashes: [TrashEntry], treasures: [TreasureEntry]) {
        for trash in trashes {
            modelContext.delete(trash)
        }
        for treasure in treasures {
            modelContext.delete(treasure)
        }
    }
}
