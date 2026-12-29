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
}

@CaseCheckable(.public)
@AssociatedValue(.public)
public enum ResolvedGenericRequirementContent: Sendable, Equatable {
    case type(MangledName)
    case `protocol`(SymbolOrElement<ProtocolDescriptorWithObjCInterop>)
    case layout(GenericRequirementLayoutKind)
    case conformance(ProtocolConformanceDescriptor)
    case invertedProtocols(GenericRequirementContent.InvertedProtocols)
    /// A requirement whose kind, or whose layout kind, this reader does not
    /// know: what its content word holds depends on the kind. Reading it
    /// does not throw, so one such record does not lose the protocol or
    /// type that carries it, nor every other one read beside it
    /// (`MachOFile.Swift.protocols` maps with `try`). Printing it throws
    /// ``MachOSwiftSectionError/unknownGenericRequirement(requirementOffset:)``.
    case unknown
}
