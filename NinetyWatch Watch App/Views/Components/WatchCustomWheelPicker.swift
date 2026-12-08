import SwiftUI

/// Lightweight crown-driven circular picker for watchOS.
///
/// Renders only the visible items with offset/opacity math instead of a
/// large ScrollView, which avoids first-open lag and Crown warnings.
/// The Digital Crown drives the selected index.
struct WatchCustomWheelPicker: View {
    @Binding var selectedValue: Int
    let range: ClosedRange<Int>
    var isFocused: Bool = false
    var onTap: (() -> Void)? = nil

    var count: Int { range.upperBound - range.lowerBound + 1 }
    let itemHeight: CGFloat = 34
    let containerHeight: CGFloat = 100

    /// Number of items visible above and below the center item.
    private let visibleRadius = 2

    var body: some View {
        ZStack {
            ForEach(-visibleRadius...visibleRadius, id: \.self) { offset in
                let rawIndex = selectedValue - range.lowerBound + offset
                let wrappedIndex = ((rawIndex % count) + count) % count
                let value = range.lowerBound + wrappedIndex

                let normalised = Double(offset) // -2, -1, 0, 1, 2
                let absNorm = abs(normalised)

                Text(String(format: "%02d", value))
                    .font(.system(size: 28, weight: isFocused ? .semibold : .light, design: .rounded))
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                    .frame(height: itemHeight)
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(isFocused ? Color.blue : Color.white.opacity(0.8))
                    .opacity(offset == 0 ? 1.0 : max(0.15, 1.0 - absNorm * 0.35))
                    .scaleEffect(offset == 0 ? 1.0 : max(0.7, 1.0 - absNorm * 0.12))
                    .rotation3DEffect(
                        .degrees(normalised * -20),
                        axis: (x: 1, y: 0, z: 0),
                        perspective: 0.5
                    )
                    .offset(y: normalised * itemHeight * 0.85)
            }
        }
        .frame(height: containerHeight)
        .contentShape(Rectangle())
        .animation(.snappy(duration: 0.15), value: selectedValue)
        .onTapGesture {
            onTap?()
        }
    }
}
