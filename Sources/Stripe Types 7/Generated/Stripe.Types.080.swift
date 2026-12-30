public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticTax: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var disabledReason: Stripe.AutomaticTax.DisabledReason?
        public var liability: Stripe.ConnectAccountReference?
        public var provider: String?
        public var status: Stripe.AutomaticTax.Status?

        public init(
            enabled: Bool,
            disabledReason: Stripe.AutomaticTax.DisabledReason? = nil,
            liability: Stripe.ConnectAccountReference? = nil,
            provider: String? = nil,
            status: Stripe.AutomaticTax.Status? = nil
        ) {
            self.enabled = enabled
            self.disabledReason = disabledReason
            self.liability = liability
            self.provider = provider
            self.status = status
        }
    }
}

extension Stripe.AutomaticTax.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "finalization_requires_location_inputs": .finalizationRequiresLocationInputs
            case "finalization_system_error": .finalizationSystemError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .finalizationRequiresLocationInputs: "finalization_requires_location_inputs"
        case .finalizationSystemError: "finalization_system_error"
        case .other(let value): value
        }
    }
}

extension Stripe.AutomaticTax.Status {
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

extension Stripe.AutomaticTax {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case finalizationRequiresLocationInputs
        case finalizationSystemError
        case other(String)
    }
}

extension Stripe.AutomaticTax {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case failed
        case requiresLocationInputs
        case other(String)
    }
}
