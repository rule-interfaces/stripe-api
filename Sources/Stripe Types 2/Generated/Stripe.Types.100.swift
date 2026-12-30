public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryReceivedCreditsResourceReversalDetails: Hashable, Sendable, JSON.Coded {
        public var deadline: Int64?
        public var restrictedReason: Stripe.TreasuryReceivedCreditsResourceReversalDetails.RestrictedReason?

        public init(deadline: Int64? = nil, restrictedReason: Stripe.TreasuryReceivedCreditsResourceReversalDetails.RestrictedReason? = nil) {
            self.deadline = deadline
            self.restrictedReason = restrictedReason
        }
    }
}

extension Stripe.TreasuryReceivedCreditsResourceReversalDetails.RestrictedReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "already_reversed": .alreadyReversed
            case "deadline_passed": .deadlinePassed
            case "network_restricted": .networkRestricted
            case "other": .other
            case "source_flow_restricted": .sourceFlowRestricted
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alreadyReversed: "already_reversed"
        case .deadlinePassed: "deadline_passed"
        case .networkRestricted: "network_restricted"
        case .other: "other"
        case .sourceFlowRestricted: "source_flow_restricted"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.TreasuryReceivedCreditsResourceReversalDetails {
    public enum RestrictedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alreadyReversed
        case deadlinePassed
        case networkRestricted
        case other
        case sourceFlowRestricted
        case otherValue(String)
    }
}
