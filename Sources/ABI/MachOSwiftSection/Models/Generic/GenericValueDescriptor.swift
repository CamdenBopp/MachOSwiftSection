import Foundation
import MachOKit
import MachOBase

@ResolvableLocatableLayoutWrapper
public struct GenericValueDescriptor {
    public struct Layout: LayoutProtocol {
        public let type: UInt32
    }
}

extension GenericValueDescriptor {
    /// The value parameter's type, or `nil` for one the ABI does not
    /// define: the word is file bytes.
    public var type: GenericValueType? {
        .init(rawValue: layout.type)
    }
}
