import MachOBase
import FoundationToolbox

@CaseCheckable(.public)
@AssociatedValue(.public)
public enum GenericRequirementContent: Sendable, Equatable {
    public struct InvertedProtocols: Sendable, Equatable {
        public let genericParamIndex: UInt16
        public let protocols: InvertibleProtocolSet
    }

    case type(RelativeDirectPointer<MangledName>)
    case `protocol`(RelativeProtocolDescriptorPointer)
    case layout(GenericRequirementLayoutKind)
    case conformance(RelativeIndirectablePointer<ProtocolConformanceDescriptor, Pointer<ProtocolConformanceDescriptor>>)
    case invertedProtocols(GenericRequirementContent.InvertedProtocols)
    /// A requirement whose kind, or whose layout kind, the ABI does not
    /// define. Its content word cannot be interpreted: what it holds
    /// depends on the kind. The fields are file bytes, and a reader says
    /// so instead of stopping.
    case unknown
}

@CaseCheckable(.public)
@AssociatedValue(.public)
public enum ResolvedGenericRequirementContent: Sendable, Equatable {
    case type(MangledName)
    case `protocol`(SymbolOrElement<ProtocolDescriptorWithObjCInterop>)
    case layout(GenericRequirementLayoutKind)
    case conformance(ProtocolConformanceDescriptor)
    case invertedProtocols(GenericRequirementContent.InvertedProtocols)
    /// See ``GenericRequirementContent/unknown``.
    case unknown
}
