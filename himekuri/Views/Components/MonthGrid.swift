//
//  MonthGrid.swift
//  himekuri
//
//  The mini month calendar printed at the foot of every page.
//

import SwiftUI

struct MonthGrid: View {
    let info: DayInfo
    let t: PageTheme
    var design: Font.Design = .serif
    var latinHeader = false

    var body: some View {
        // Sunday-first glyphs, read through the column map so the header
        // always names the day standing under it.
        let names = latinHeader
            ? ["S", "M", "T", "W", "T", "F", "S"]
            : ["日", "月", "火", "水", "木", "金", "土"]
        // Stacks rather than `Grid` (macOS 13+): every column here is a fixed
        // 12pt anyway, so the grid was never doing any work worth its minimum.
        VStack(spacing: 2.5) {
            HStack(spacing: 7.5) {
                ForEach(0..<7, id: \.self) { i in
                    Text(verbatim: names[weekday(i) - 1])
                        .font(latinHeader
                            ? .system(size: 7, weight: .bold, design: design)
                            : Theme.kanji(7))
                        .foregroundStyle(columnColor(i))
                        .frame(width: 12)
                }
            }
            ForEach(info.grid.indices, id: \.self) { r in
                HStack(spacing: 7.5) {
                    ForEach(0..<7, id: \.self) { c in
                        cell(info.grid[r][c], column: c)
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func cell(_ d: Int?, column c: Int) -> some View {
        if let d {
            let isToday = d == info.day
            Text(verbatim: "\(d)")
                .font(.system(size: 8, weight: isToday ? .black : .semibold, design: design).monospacedDigit())
                .foregroundStyle(isToday ? t.paper : columnColor(c))
                .frame(width: 12, height: 11)
                .background(
                    // The box is the column's own ink, as it has always been —
                    // under a Sunday-start week that is `t.accent(for: info)`.
                    isToday ? AnyShapeStyle(columnColor(c)) : AnyShapeStyle(.clear),
                    in: RoundedRectangle(cornerRadius: 2)
                )
        } else {
            Color.clear.frame(width: 12, height: 11)
        }
    }

    /// The weekday (1 = Sunday … 7 = Saturday) printed in column `c`.
    private func weekday(_ c: Int) -> Int { info.weekStart.weekday(inColumn: c) }

    /// Only the two edges of the week are inked, whatever days they hold: a
    /// Sunday-start week leads with the red and closes in blue, the other two
    /// lead with the blue and close on the red.
    private func columnColor(_ c: Int) -> Color {
        switch c {
        case 0: info.weekStart == .sunday ? t.sunday : t.saturday
        case 6: info.weekStart == .sunday ? t.saturday : t.sunday
        default: t.ink
        }
    }
}
