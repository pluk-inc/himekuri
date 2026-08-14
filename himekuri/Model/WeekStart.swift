//
//  WeekStart.swift
//  himekuri
//
//  Which day the printed week begins on.
//

import Foundation

/// The first column of the mini month grid. Raw values are Gregorian weekday
/// numbers, so they drop straight into `Calendar.firstWeekday`.
nonisolated enum WeekStart: Int, CaseIterable {
    case saturday = 7
    case sunday = 1
    case monday = 2

    static let defaultsKey = "himekuri.weekStart"

    /// What every pad printed before the setting existed.
    static let `default` = WeekStart.sunday

    /// An unset key reads back as 0, which is no weekday at all.
    static var current: WeekStart {
        WeekStart(rawValue: UserDefaults.standard.integer(forKey: defaultsKey)) ?? .default
    }

    var title: String {
        switch self {
        case .saturday: String(localized: "Saturday")
        case .sunday: String(localized: "Sunday")
        case .monday: String(localized: "Monday")
        }
    }

    /// Which column (0–6) a weekday (1 = Sunday … 7 = Saturday) prints in.
    func column(of weekday: Int) -> Int { (weekday - rawValue + 7) % 7 }

    /// The weekday printed in a column — `column(of:)` the other way round.
    func weekday(inColumn column: Int) -> Int { (rawValue + column - 1) % 7 + 1 }
}
