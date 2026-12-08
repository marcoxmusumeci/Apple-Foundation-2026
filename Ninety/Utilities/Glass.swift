import SwiftUI

public struct Glass {
    public static var regular: Glass { Glass(variant: .regular) }
    public static var clear: Glass { Glass(variant: .clear) }
    public static var identity: Glass { Glass(variant: .identity) }
    
    var variant: GlassVariant
    var tintColor: Color?
    var isInteractive: Bool = false
    
    public func tint(_ color: Color) -> Glass {
        var copy = self
        copy.tintColor = color
        return copy
    }
    
    public func interactive() -> Glass {
        var copy = self
        copy.isInteractive = true
        return copy
    }
}
