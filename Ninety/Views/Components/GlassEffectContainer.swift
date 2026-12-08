import SwiftUI

// MARK: - Container

public struct GlassEffectContainer<Content: View>: View {
    var spacing: CGFloat?
    let content: Content
    
    public init(spacing: CGFloat? = nil, @ViewBuilder content: @escaping () -> Content) {
        self.spacing = spacing
        self.content = content()
    }
    
    public init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content()
    }
    
    public var body: some View {
        // Groups content so glass effects can share a container.
        content
    }
}
