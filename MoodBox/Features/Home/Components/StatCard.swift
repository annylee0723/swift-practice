//
//  StatCard.swift
//  MoodBox
//
//  Created by Anny Lee on 4/26/26.
//

import SwiftUI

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
    StatCard(
        emoji: "🗑️",
        label: "버린 빡침",
        count: 5,
        color: .red
    )
    .padding()
    .background(Color(red: 0.98, green: 0.97, blue: 0.95))
}
