public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionTaxIdCollection: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var required: Stripe.PaymentPagesCheckoutSessionTaxIdCollection.Required

        public init(enabled: Bool, required: Stripe.PaymentPagesCheckoutSessionTaxIdCollection.Required) {
            self.enabled = enabled
            self.required = required
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionTaxIdCollection.Required {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "if_supported": .ifSupported
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ifSupported: "if_supported"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionTaxIdCollection {
    public enum Required: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ifSupported
        case never
        case other(String)
    }
}
