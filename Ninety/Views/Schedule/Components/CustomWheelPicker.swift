import SwiftUI

struct CustomWheelPicker: View {
    @Binding var selectedValue: Int
    let range: ClosedRange<Int>
    let isMinutes: Bool
    let isActive: Bool
    let isPickerMode: Bool
    
    @State var viewPosition: Int?
    @State var userDidScroll = false
    @AppStorage("hapticFeedbackEnabled") var hapticFeedbackEnabled: Bool = true
    @Environment(\.colorScheme) var colorScheme
    let selectionHaptic = UISelectionFeedbackGenerator()
    
    // Keep enough repeated rows to feel infinite without paying for an oversized subtree on open.
    let multiplier = 3
    var count: Int { range.upperBound - range.lowerBound + 1 }
    var focusTint: Color {
        colorScheme == .light
        ? Color.black.opacity(0.06)
        : Color.white.opacity(0.08)
    }

    var body: some View {
        let baseOpacity = isActive ? 1.0 : 0.4
        let blurOpacity = isActive ? 0.3 : 0.1

        ZStack {
            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(spacing: 0) {
                    ForEach(0..<(count * multiplier), id: \.self) { index in
                        let value = range.lowerBound + (index % count)

                        Text(String(format: "%02d", value))
                            .font(.system(size: 72, weight: .light, design: .rounded))
                            .monospacedDigit()
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                            .frame(height: 96)
                            .foregroundStyle(.primary)
                            .scrollTransition(axis: .vertical) { content, phase in
                                content
                                    .opacity(phase.isIdentity ? baseOpacity : (isPickerMode ? blurOpacity : 0.0))
                                    .scaleEffect(phase.isIdentity ? 1.0 : (isPickerMode ? 0.82 : 1.0))
                                    .rotation3DEffect(
                                        .degrees(Double(phase.value) * -20),
                                        axis: (x: 1, y: 0, z: 0),
                                        perspective: 0.5
                                    )
                                    .offset(y: phase.value * 12)
                            }
                            .id(index)
                    }
                }
                .scrollTargetLayout()
            }
            .safeAreaPadding(.vertical, 66) // (Container 228 - Item 96) / 2
            .scrollPosition(id: $viewPosition, anchor: .center)
            .scrollTargetBehavior(.viewAligned)
            .onScrollPhaseChange { _, newPhase in
                if newPhase == .interacting {
                    userDidScroll = true
                    if hapticFeedbackEnabled { selectionHaptic.prepare() }
                } else if newPhase == .idle {
                    userDidScroll = false
                    // Ensure the selection matches the final idle position
                    if let pos = viewPosition {
                        let newValue = range.lowerBound + (pos % count)
                        if newValue != selectedValue {
                            selectedValue = newValue
                        }
                    }
                }
            }
            .onChange(of: viewPosition) { oldPos, newPos in
                guard let new = newPos else { return }
                let newValue = range.lowerBound + (new % count)
                
                if newValue != selectedValue {
                    // Update value while scrolling for immediate feedback
                    if userDidScroll {
                        selectedValue = newValue
                        if hapticFeedbackEnabled {
                            selectionHaptic.selectionChanged()
                            selectionHaptic.prepare()
                        }
                    }
                }
            }
            .onChange(of: selectedValue) { _, newSelected in
                if !userDidScroll, let currentPos = viewPosition {
                    let currentShownValue = range.lowerBound + (currentPos % count)
                    if currentShownValue != newSelected {
                        var diff = newSelected - currentShownValue
                        let half = count / 2
                        if diff > half { diff -= count }
                        else if diff < -half { diff += count }
                        
                        viewPosition = currentPos + diff
                    }
                }
            }
            .onAppear {
                let midIndexOrigin = (multiplier / 2) * count
                let offset = selectedValue - range.lowerBound
                viewPosition = midIndexOrigin + offset
            }
        }
    }
}

#Preview {
    ScheduleView()
        .environmentObject(ScheduleViewModel())
        .environmentObject(TourFrameStore())
}
