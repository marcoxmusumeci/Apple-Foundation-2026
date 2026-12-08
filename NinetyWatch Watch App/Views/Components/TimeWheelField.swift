import SwiftUI

struct TimeWheelField: View {
    @Binding var hour: Int
    @Binding var minute: Int
    let initialFocus: WatchTimeField

    @State var focusedField: WatchTimeField
    @State var crownValue: Double = 0
    @FocusState private var isFieldFocused: Bool

    init(hour: Binding<Int>, minute: Binding<Int>, initialFocus: WatchTimeField) {
        _hour = hour
        _minute = minute
        self.initialFocus = initialFocus
        _focusedField = State(initialValue: initialFocus)
    }

    var selectedValue: Int {
        focusedField == .hour ? hour : minute
    }

    var selectedRange: ClosedRange<Double> {
        focusedField == .hour ? 0...23 : 0...59
    }

    var body: some View {
        HStack(spacing: 8) {
            WatchCustomWheelPicker(selectedValue: $hour, range: 0...23, isFocused: focusedField == .hour) {
                focusedField = .hour
            }
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
            .onTapGesture {
                focusedField = .hour
            }
            
            Text(":")
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .opacity(0.5)
                .padding(.bottom, 2)

            WatchCustomWheelPicker(selectedValue: $minute, range: 0...59, isFocused: focusedField == .minute) {
                focusedField = .minute
            }
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
            .onTapGesture {
                focusedField = .minute
            }
        }
        .frame(height: 100)
        .padding(.horizontal, 10)
        .background {
            Capsule()
                .fill(.white.opacity(0.08))
                .overlay {
                    Capsule()
                        .strokeBorder(.white.opacity(0.12), lineWidth: 0.8)
                }
        }
        .clipShape(Capsule())
        .onAppear {
            focusedField = initialFocus
            crownValue = Double(selectedValue)
            isFieldFocused = true
        }
        .onChange(of: focusedField) { _, _ in
            crownValue = Double(selectedValue)
        }
        .onChange(of: hour) { _, newHour in
            guard focusedField == .hour else { return }
            if Int(round(crownValue)) != newHour {
                crownValue = Double(newHour)
            }
        }
        .onChange(of: minute) { _, newMinute in
            guard focusedField == .minute else { return }
            if Int(round(crownValue)) != newMinute {
                crownValue = Double(newMinute)
            }
        }
        .onChange(of: crownValue) { _, newCrown in
            let rounded = Int(round(newCrown))
            switch focusedField {
            case .hour:
                if rounded != hour {
                    hour = rounded
                }
            case .minute:
                if rounded != minute {
                    minute = rounded
                }
            }
        }
        .focused($isFieldFocused)
        .focusable(true)
        .digitalCrownRotation(
            $crownValue,
            from: selectedRange.lowerBound,
            through: selectedRange.upperBound,
            by: 1,
            sensitivity: .low,
            isContinuous: true,
            isHapticFeedbackEnabled: true
        )
    }
}
