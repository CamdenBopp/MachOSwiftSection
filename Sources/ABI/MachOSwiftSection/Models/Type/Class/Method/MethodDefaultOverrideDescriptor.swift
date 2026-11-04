import Foundation
import MachOKit
import MachOBase

@ResolvableLocatableLayoutWrapper
public struct MethodDefaultOverrideDescriptor {
    public struct Layout: LayoutProtocol {
        public let replacement: RelativeMethodDescriptorPointer
        public let original: RelativeMethodDescriptorPointer
        public let implementation: RelativeDirectRawPointer
    }
}

extension MethodDefaultOverrideDescriptor {
    /// File offset of the default-override implementation, or `nil` for a
    /// null pointer. See `MethodDescriptor.implementationOffset`.
    @available(*, deprecated, message: "The pointer's delta counts in memory: pass a ReadingContext, implementationOffset(in: context).")
    public var implementationOffset: Int? {
        resolvedDirectOffset(from: \.implementation)
    }

    /// The offset of the implementation in `context`, `nil` for a null pointer
    /// or one that leads to no bytes.
    public func implementationOffset(in context: some ReadingContext) -> Int? {
        resolvedDirectOffset(from: \.implementation, in: context)
    }
}

// MARK: - ReadingContext Support

extension MethodDefaultOverrideDescriptor {
    public func originalMethodDescriptor(in context: some ReadingContext) throws -> SymbolOrElement<MethodDescriptor>? {
        return try layout.original.resolve(at: try context.addressFromOffset(offset(of: \.original)), in: context).asOptional
    }

    public func replacementMethodDescriptor(in context: some ReadingContext) throws -> SymbolOrElement<MethodDescriptor>? {
        return try layout.replacement.resolve(at: try context.addressFromOffset(offset(of: \.replacement)), in: context).asOptional
    }

    /// The default-override implementation's location as an address in
    /// `context`, or `nil` for a null pointer.
    public func implementationAddress<Context: ReadingContext>(in context: Context) throws -> Context.Address? {
        guard let implementationOffset = implementationOffset(in: context) else { return nil }
        return try context.addressFromOffset(implementationOffset)
    }
}
