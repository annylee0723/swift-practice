import SwiftUI
import SwiftData

struct ContentView: View {
    // MARK: - SwiftData 연결
    @Environment(\.modelContext) private var modelContext
    
    @Query(sort: \TrashEntry.createdAt, order: .reverse)
    private var trashes: [TrashEntry]
    
    @Query(sort: \TreasureEntry.createdAt, order: .reverse)
    private var treasures: [TreasureEntry]
    
    // MARK: - UI 상태
    @State private var lastAction: String = "아직 아무것도 안 했어요"
    
    var body: some View {
        ZStack {
            // 배경 그라디언트
            LinearGradient(
                colors: [
                    Color(red: 0.98, green: 0.97, blue: 0.95),
                    Color(red: 0.94, green: 0.92, blue: 0.88)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            // 컨텐츠 영역
            VStack(spacing: 30) {
                // 제목
                VStack(spacing: 8) {
                    Text("🗑️ MoodBox 💎")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("내 마음의 쓰레기와 보물")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 40)
                
                // 통계 카드
                HStack(spacing: 16) {
                    StatCard(
                        emoji: "🗑️",
                        label: "버린 빡침",
                        count: trashes.count,
                        color: .red
                    )
                    
                    StatCard(
                        emoji: "💎",
                        label: "모은 보물",
                        count: treasures.count,
                        color: .yellow
                    )
                }
                .padding(.horizontal)
                
                // 마지막 액션
                Text(lastAction)
                    .font(.callout)
                    .foregroundStyle(.secondary)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.6))
                    .cornerRadius(12)
                    .padding(.horizontal)
                
                // 버튼들
                VStack(spacing: 12) {
                    Button {
                        addTrash()
                    } label: {
                        Label("빡친 거 버리기", systemImage: "trash.fill")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red.opacity(0.9))
                            .foregroundStyle(.white)
                            .cornerRadius(14)
                    }
                    
                    Button {
                        addTreasure()
                    } label: {
                        Label("행복 보물로 저장", systemImage: "sparkles")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange.opacity(0.9))
                            .foregroundStyle(.white)
                            .cornerRadius(14)
                    }
                    
                    if !trashes.isEmpty || !treasures.isEmpty {
                        Button("전부 삭제", role: .destructive) {
                            deleteAll()
                        }
                        .font(.subheadline)
                    }
                }
                .padding(.horizontal)
                
                Spacer()
            }
        }
        .animation(.spring(response: 0.4), value: trashes.count)
        .animation(.spring(response: 0.4), value: treasures.count)
    }
    
    // MARK: - 액션 함수들
    
    private func addTrash() {
        let newTrash = TrashEntry(
            content: "오늘의 빡침 #\(trashes.count + 1)",
            intensity: Int.random(in: 1...5)
        )
        modelContext.insert(newTrash)
        lastAction = "🗑️ 쓰레기 버림 (총 \(trashes.count + 1)개)"
    }
    
    private func addTreasure() {
        let newTreasure = TreasureEntry(
            content: "오늘의 행복 #\(treasures.count + 1)",
            sparkleScore: Int.random(in: 1...5)
        )
        modelContext.insert(newTreasure)
        lastAction = "💎 보물 저장 (총 \(treasures.count + 1)개)"
    }
    
    private func deleteAll() {
        for trash in trashes {
            modelContext.delete(trash)
        }
        for treasure in treasures {
            modelContext.delete(treasure)
        }
        lastAction = "전부 삭제 완료 ✨"
    }
}

// MARK: - StatCard 컴포넌트
struct StatCard: View {
    let emoji: String
    let label: String
    let count: Int
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Text(emoji)
                .font(.system(size: 40))
            
            Text("\(count)")
                .font(.system(size: 36, weight: .bold, design: .rounded))
                .foregroundStyle(color)
                .contentTransition(.numericText())
            
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(Color.white.opacity(0.7))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 10, y: 4)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [TrashEntry.self, TreasureEntry.self], inMemory: true)
}
