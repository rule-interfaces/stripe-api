public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionAutomaticTax: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var addressCollectionPrecision: Stripe.PaymentPagesCheckoutSessionAutomaticTax.AddressCollectionPrecision?
        public var liability: Stripe.ConnectAccountReference?
        public var provider: String?
        public var status: Stripe.PaymentPagesCheckoutSessionAutomaticTax.Status?

        public init(
            enabled: Bool,
            addressCollectionPrecision: Stripe.PaymentPagesCheckoutSessionAutomaticTax.AddressCollectionPrecision? = nil,
            liability: Stripe.ConnectAccountReference? = nil,
            provider: String? = nil,
            status: Stripe.PaymentPagesCheckoutSessionAutomaticTax.Status? = nil
        ) {
            self.enabled = enabled
            self.addressCollectionPrecision = addressCollectionPrecision
            self.liability = liability
            self.provider = provider
            self.status = status
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionAutomaticTax.AddressCollectionPrecision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "minimal": .minimal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .minimal: "minimal"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionAutomaticTax.Status {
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

extension Stripe.PaymentPagesCheckoutSessionAutomaticTax {
    public enum AddressCollectionPrecision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case minimal
        case other(String)
    }
}

extension Stripe.PaymentPagesCheckoutSessionAutomaticTax {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case failed
        case requiresLocationInputs
        case other(String)
    }
}
