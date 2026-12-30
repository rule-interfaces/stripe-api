public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeEnhancedEligibilityMastercardCompliance: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.DisputeEnhancedEligibilityMastercardCompliance.Status

        public init(status: Stripe.DisputeEnhancedEligibilityMastercardCompliance.Status) {
            self.status = status
        }
    }
}

extension Stripe.DisputeEnhancedEligibilityMastercardCompliance.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fee_acknowledged": .feeAcknowledged
            case "requires_fee_acknowledgement": .requiresFeeAcknowledgement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .feeAcknowledged: "fee_acknowledged"
        case .requiresFeeAcknowledgement: "requires_fee_acknowledgement"
        case .other(let value): value
        }
    }
}

extension Stripe.DisputeEnhancedEligibilityMastercardCompliance {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case feeAcknowledged
        case requiresFeeAcknowledgement
        case other(String)
    }
}
