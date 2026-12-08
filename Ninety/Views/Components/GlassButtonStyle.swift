import SwiftUI

// MARK: - Button Styles

public struct GlassButtonStyle: ButtonStyle {
    var isProminent: Bool
    var tint: Color?
    
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(isProminent ? .white : .primary)
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background {
                if isProminent {
                    Capsule()
                        .fill(tint ?? .blue)
                        .glassEffect(.regular.interactive())
                } else {
                    Capsule()
                        .glassEffect(.regular.interactive())
                }
            }
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .animation(.interactiveSpring(response: 0.35, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

public extension ButtonStyle where Self == GlassButtonStyle {
    static var glass: Self { GlassButtonStyle(isProminent: false) }
    static var glassProminent: Self { GlassButtonStyle(isProminent: true) }
}
