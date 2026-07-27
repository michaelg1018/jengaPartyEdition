//
//  Jenga: Party Edition
//  TowerView2D.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct TowerView2D: View {
    var pulled: Int = 0

    //colors i cycle through for the blocks
    let blockColors = [JColor.pink, JColor.yellow, JColor.cyan]

    var body: some View {
        VStack(spacing: 4) {
            ForEach(0..<9, id: \.self) { row in
                HStack(spacing: 4) {
                    ForEach(0..<3, id: \.self) { col in
                        RoundedRectangle(cornerRadius: 3)
                            .fill(isGone(row: row, col: col) ? Color.clear : blockColors[row % 3])
                            .frame(width: 34, height: 16)
                    }
                }
            }
        }
        //tilt the whole tower a bit more as blocks get pulled
        .rotationEffect(.degrees(lean))
    }

    //how much the tower leans
    private var lean: Double {
        min(Double(pulled) * 0.8, 7)
    }

    //check if a block got pulled out already
    private func isGone(row: Int, col: Int) -> Bool {
        if pulled >= 1 && row == 2 && col == 1 {
            return true
        }
        if pulled >= 3 && row == 4 && col == 0 {
            return true
        }
        if pulled >= 5 && row == 6 && col == 2 {
            return true
        }
        return false
    }
}

#Preview {
    TowerView2D(pulled: 4)
}
