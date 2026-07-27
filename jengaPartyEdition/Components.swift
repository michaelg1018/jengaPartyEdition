//
//  Jenga: Party Edition
//  Components.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

struct ChunkyButton: View {
    var title: String
    var color: Color = JColor.pink
    var shadow: Color = JColor.pinkShadow
    var textColor: Color = .white
    var action: () -> Void = {}

    var body: some View {
        Button(action: { Haptics.tap(); action() }) {
            Text(title)
                .font(jFont(19, .bold))
                .foregroundColor(textColor)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
        }
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 18).fill(shadow).offset(y: 6)
                RoundedRectangle(cornerRadius: 18).fill(color)
            }
        )
    }
}

struct TogglePill: View {
    @Binding var on: Bool
    var body: some View {
        ZStack(alignment: on ? .trailing : .leading) {
            Capsule().fill(on ? JColor.green : JColor.card2)
            Circle()
                .fill(on ? Color.white : JColor.textSecondary)
                .frame(width: 21, height: 21)
                .padding(3)
        }
        .frame(width: 46, height: 27)
        .onTapGesture { on.toggle() }
    }
}

struct SliderTrack: View {
    @Binding var fraction: Double
    var color: Color = JColor.yellow
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(JColor.card2).frame(height: 6)
                Capsule().fill(color).frame(width: geo.size.width * fraction, height: 6)
                Circle().fill(Color.white).frame(width: 18, height: 18)
                    .offset(x: geo.size.width * fraction - 9)
            }
            .frame(maxHeight: .infinity)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        fraction = min(max(0, value.location.x / geo.size.width), 1)
                    }
            )
        }
        .frame(height: 18)
    }
}

struct SectionLabel: View {
    var text: String
    var body: some View {
        Text(text)
            .font(jFont(11, .semibold))
            .tracking(1.5)
            .foregroundColor(JColor.textMuted)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct BackHeader: View {
    @EnvironmentObject var flow: PartyFlow
    var title: String
    var body: some View {
        HStack(spacing: 12) {
            Text("‹").font(jFont(18)).foregroundColor(Color(hex: "8a8a99"))
                .contentShape(Rectangle())
                .onTapGesture { flow.back() }
            Text(title).font(jFont(22, .bold)).foregroundColor(.white)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct SegBar: View {
    var options: [String]
    var activeIndex: Int
    var activeColor: Color = JColor.pink
    var activeText: Color = .white
    var onSelect: ((Int) -> Void)? = nil

    var body: some View {
        HStack(spacing: 6) {
            ForEach(Array(options.enumerated()), id: \.offset) { i, opt in
                Text(opt)
                    .font(jFont(13))
                    .foregroundColor(i == activeIndex ? activeText : JColor.textSecondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 9)
                    .background(RoundedRectangle(cornerRadius: 10).fill(i == activeIndex ? activeColor : Color.clear))
                    .contentShape(Rectangle())
                    .onTapGesture {
                        onSelect?(i)
                    }
            }
        }
        .padding(4)
        .background(RoundedRectangle(cornerRadius: 13).fill(JColor.card))
    }
}

struct PlayerRow: View {
    var icon: String
    var name: String
    var isHost: Bool = false
    var isYou: Bool = false

    var body: some View {
        HStack(spacing: 11) {
            Text(icon).frame(width: 36, height: 36)
                .background(RoundedRectangle(cornerRadius: 11).fill(JColor.card2))
            Text(name).font(jFont(15)).foregroundColor(Color(hex: "eeeeee"))
            Spacer()
            if isHost {
                Text("HOST 👑").font(jFont(11)).foregroundColor(Color(hex: "9a6b00"))
                    .padding(.horizontal, 9).padding(.vertical, 3).background(Capsule().fill(JColor.yellow))
            }
            if isYou {
                Text("YOU").font(jFont(11)).foregroundColor(JColor.cyanDark)
                    .padding(.horizontal, 9).padding(.vertical, 3).background(Capsule().fill(JColor.cyan))
            }
        }
        .padding(.horizontal, 13).padding(.vertical, 11)
        .background(RoundedRectangle(cornerRadius: 14).fill(JColor.card))
    }
}
