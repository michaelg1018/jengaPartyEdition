//
//  Jenga: Party Edition
//  Theme.swift
//  Members: Jaylen Mosley, Joaquin Pena, Michael Garza, Zoe Yu
//  Course: CS371L
//

import SwiftUI

extension Color {
    init(hex: String) {
        let s = hex.hasPrefix("#") ? String(hex.dropFirst()) : hex
        var v: UInt64 = 0
        Scanner(string: s).scanHexInt64(&v)
        let r = Double((v >> 16) & 0xff) / 255
        let g = Double((v >> 8) & 0xff) / 255
        let b = Double(v & 0xff) / 255
        self.init(red: r, green: g, blue: b)
    }
}

enum JColor {
    static let bg = Color(hex: "13131c")
    static let bgMenu = Color(hex: "14141d")
    static let card = Color(hex: "1d1d28")
    static let card2 = Color(hex: "26263a")

    static let pink = Color(hex: "ff3d8b")
    static let pinkShadow = Color(hex: "c41e63")
    static let pinkLight = Color(hex: "ff6b8b")

    static let cyan = Color(hex: "3dd6ff")
    static let cyanDark = Color(hex: "06222c")
    static let cyanShadow = Color(hex: "1c89ad")

    static let yellow = Color(hex: "ffd23d")
    static let green = Color(hex: "39d36e")
    static let greenShadow = Color(hex: "1f9d57")
    static let purple = Color(hex: "7c5cff")

    static let textMain = Color(hex: "f2f2f5")
    static let textSecondary = Color(hex: "9a9aa8")
    static let textMuted = Color(hex: "6a6a78")
}

func jFont(_ size: CGFloat, _ weight: Font.Weight = .semibold) -> Font {
    .system(size: size, weight: weight, design: .rounded)
}
