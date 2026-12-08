import SwiftUI

// MARK: - Implementation Details

struct LiquidGlassModifier<S: Shape>: ViewModifier {
    let glass: Glass
    let shape: S
    
    @Environment(\.colorScheme) var colorScheme
    @State private var isHovered = false
    
    func body(content: Content) -> some View {
        if #available(iOS 26.0, watchOS 11.0, *) {
            // No additional effect is needed on systems with native glass support.
            content
        } else {
            content
                .background {
                    ZStack {
                        // Material-based lensing approximation.
                        Group {
                            if glass.variant == .clear {
                                shape.fill(.clear)
                            } else {
                                shape.fill(.ultraThinMaterial)
                            }
                        }
                        .environment(\.colorScheme, colorScheme) // Ensure material matches theme
                        
                        if let tint = glass.tintColor {
                            shape
                                .fill(tint.opacity(0.15))
                        }
                        
                        // Specular Highlight
                        shape
                            .stroke(
                                LinearGradient(
                                    colors: [.white.opacity(0.4), .clear, .white.opacity(0.1)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 0.5
                            )
                    }
                    .shadow(color: .black.opacity(colorScheme == .dark ? 0.5 : 0.1), radius: 10, y: 5)
                }
                // Interactive behaviors
                .compositingGroup() // Ensure effects apply to the whole stack
        }
    }
}
