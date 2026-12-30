public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsCardPresentRouting: Hashable, Sendable, JSON.Coded {
        public var requestedPriority: Stripe.PaymentMethodOptionsCardPresentRouting.RequestedPriority?

        public init(requestedPriority: Stripe.PaymentMethodOptionsCardPresentRouting.RequestedPriority? = nil) {
            self.requestedPriority = requestedPriority
        }
    }
}

extension Stripe.PaymentMethodOptionsCardPresentRouting.RequestedPriority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "domestic": .domestic
            case "international": .international
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .domestic: "domestic"
        case .international: "international"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodOptionsCardPresentRouting {
    public enum RequestedPriority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case domestic
        case international
        case other(String)
    }
}
