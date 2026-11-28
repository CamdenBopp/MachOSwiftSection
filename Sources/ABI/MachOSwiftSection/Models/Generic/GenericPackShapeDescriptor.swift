import MachOKit
import MachOBase

@ResolvableLocatableLayoutWrapper
public struct GenericPackShapeDescriptor {
    public struct Layout: LayoutProtocol {
        public let kind: UInt16
        public let index: UInt16
        public let shapeClass: UInt16
        public let unused: UInt16
    }
}

extension GenericPackShapeDescriptor {
    /// The pack's kind, or `nil` for one the ABI does not define: the
    /// two bytes are file bytes.
    public var kind: GenericPackKind? {
        .init(rawValue: layout.kind)
    }
}
