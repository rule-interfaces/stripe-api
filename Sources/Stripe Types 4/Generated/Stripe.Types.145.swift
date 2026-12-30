public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsCard: Hashable, Sendable, JSON.Coded {
        public var installments: Stripe.InvoiceInstallmentsCard?
        public var requestThreeDSecure: Stripe.InvoicePaymentMethodOptionsCard.RequestThreeDSecure?

        public init(installments: Stripe.InvoiceInstallmentsCard? = nil, requestThreeDSecure: Stripe.InvoicePaymentMethodOptionsCard.RequestThreeDSecure? = nil) {
            self.installments = installments
            self.requestThreeDSecure = requestThreeDSecure
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsCard.RequestThreeDSecure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any": .any
            case "automatic": .automatic
            case "challenge": .challenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "any"
        case .automatic: "automatic"
        case .challenge: "challenge"
        case .other(let value): value
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsCard {
    public enum RequestThreeDSecure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case automatic
        case challenge
        case other(String)
    }
}
