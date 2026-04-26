import SwiftUI

struct ContentView: View {
    // MARK: - 상태 (useState 같은 거)
    @State private var trashCount: Int = 0
    @State private var treasureCount: Int = 0
    @State private var lastAction: String = "아직 아무것도 안 했어요"
    
    var body: some View {
        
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
                    emoji: trashCount > 10 ? "🔥" : "🗑️",
                    label: "버린 빡침",
                    count: trashCount,
                    color: .red
                )
                
                StatCard(
                    emoji: "💎",
                    label: "모은 보물",
                    count: treasureCount,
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
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
            
            // 버튼들
            VStack(spacing: 12) {
                Button {
                    trashCount += 1
                    lastAction = "🗑️ 빡친 거 하나 버림 (총 \(trashCount)개)"
                } label: {
                    Label("개열받는 감정 버리기", systemImage: "trash.fill")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red.opacity(0.9))
                        .foregroundStyle(.white)
                        .cornerRadius(14)
                }
                
                Button {
                    treasureCount += 1
                    lastAction = "💎 행복 하나 모음 (총 \(treasureCount)개)"
                } label: {
                    Label("내 보물 같은 순간 저장", systemImage: "sparkles")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange.opacity(0.9))
                        .foregroundStyle(.white)
                        .cornerRadius(14)
                }
                
                if trashCount > 0 || treasureCount > 0 {
                    Button("초기화", role: .destructive) {
                        trashCount = 0
                        treasureCount = 0
                        lastAction = "초기화 완료 ✨"
                    }
                    .font(.subheadline)
                }
            }
            .padding(.horizontal)
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)  // 👈 화면 꽉 채우기
        .background(Color(red: 0.98, green: 0.96, blue: 0.92))  // 👈 배경색!
        .animation(.spring(response: 0.4), value: trashCount)
        .animation(.spring(response: 0.4), value: treasureCount)
    }
}

// MARK: - 재사용 컴포넌트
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
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

#Preview {
    ContentView()
}
