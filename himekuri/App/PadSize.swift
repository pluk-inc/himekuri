//
//  PadSize.swift
//  himekuri
//

import Foundation

/// How large the calendar is drawn on screen. All sizes are scaled
/// from the original design so page layouts and animations are consistent.
enum PadSize: Int, CaseIterable {
    case small = 0
    case medium = 1
    case large = 2

    static let defaultsKey = "himekuri.padSize"
    static let `default` = PadSize.medium

    static var current: PadSize {
        PadSize(rawValue: UserDefaults.standard.integer(forKey: defaultsKey)) ?? .default
    }

    /// Scale factor in increments of 25%
    var scale: CGFloat {
        switch self {
        case .small: 0.75
        case .medium: 1
        case .large: 1.25
        }
    }

    var title: String {
        switch self {
        case .small: String(localized: "Small")
        case .medium: String(localized: "Medium")
        case .large: String(localized: "Large")
        }
    }
}
