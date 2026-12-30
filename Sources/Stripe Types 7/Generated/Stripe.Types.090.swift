public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotesResourceAutomaticTax: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var liability: Stripe.ConnectAccountReference?
        public var provider: String?
        public var status: Stripe.QuotesResourceAutomaticTax.Status?

        public init(enabled: Bool, liability: Stripe.ConnectAccountReference? = nil, provider: String? = nil, status: Stripe.QuotesResourceAutomaticTax.Status? = nil) {
            self.enabled = enabled
            self.liability = liability
            self.provider = provider
            self.status = status
        }
    }
}

extension Stripe.QuotesResourceAutomaticTax.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "failed": .failed
            case "requires_location_inputs": .requiresLocationInputs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .failed: "failed"
        case .requiresLocationInputs: "requires_location_inputs"
        case .other(let value): value
        }
    }
}

extension Stripe.QuotesResourceAutomaticTax {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case failed
        case requiresLocationInputs
        case other(String)
    }
}
