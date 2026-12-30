public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesResourceUncollectibleStatusDetails: Hashable, Sendable, JSON.Coded {
        public var reason: Stripe.InvoicesResourceUncollectibleStatusDetails.Reason?

        public init(reason: Stripe.InvoicesResourceUncollectibleStatusDetails.Reason? = nil) {
            self.reason = reason
        }
    }
}

extension Stripe.InvoicesResourceUncollectibleStatusDetails.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max_payment_attempts": .maxPaymentAttempts
            case "payment_not_received": .paymentNotReceived
            case "subscription_canceled": .subscriptionCanceled
            case "subscription_paused": .subscriptionPaused
            case "user_forgiven": .userForgiven
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .maxPaymentAttempts: "max_payment_attempts"
        case .paymentNotReceived: "payment_not_received"
        case .subscriptionCanceled: "subscription_canceled"
        case .subscriptionPaused: "subscription_paused"
        case .userForgiven: "user_forgiven"
        case .other(let value): value
        }
    }
}

extension Stripe.InvoicesResourceUncollectibleStatusDetails {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maxPaymentAttempts
        case paymentNotReceived
        case subscriptionCanceled
        case subscriptionPaused
        case userForgiven
        case other(String)
    }
}
