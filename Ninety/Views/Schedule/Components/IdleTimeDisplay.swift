import SwiftUI

struct IdleTimeDisplay: View {
    let hour: Int
    let minute: Int
    let isActive: Bool

    var hourText: String { String(format: "%02d", hour) }
    var minuteText: String { String(format: "%02d", minute) }

    var body: some View {
        HStack(spacing: 12) {
            timeUnit(hourText)

            Text(":")
                .font(.system(size: 58, weight: .regular, design: .rounded))
                .foregroundStyle(.primary)
                .opacity(isActive ? 0.72 : 0.28)
                .offset(y: -3)

            timeUnit(minuteText)
        }
        .frame(width: 286, height: 280)
    }

    @ViewBuilder
    func timeUnit(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 72, weight: .light, design: .rounded))
            .monospacedDigit()
            .lineLimit(1)
            .minimumScaleFactor(0.5)
            .frame(width: 100, height: 96)
            .foregroundStyle(.primary)
            .opacity(isActive ? 1.0 : 0.4)
    }
}

