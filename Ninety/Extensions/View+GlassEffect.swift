import SwiftUI

// MARK: - Modifiers

public extension View {
    @ViewBuilder
    func glassEffect<S: Shape>(
        _ glass: Glass = .regular,
        in shape: S = Capsule(),
        isEnabled: Bool = true
    ) -> some View {
        if isEnabled && glass.variant != .identity {
            self.modifier(LiquidGlassModifier(glass: glass, shape: shape))
        } else {
            self
        }
    }
    
    func glassEffectID<ID: Hashable>(
        _ id: ID,
        in namespace: Namespace.ID
    ) -> some View {
        self.matchedGeometryEffect(id: id, in: namespace)
    }
}
