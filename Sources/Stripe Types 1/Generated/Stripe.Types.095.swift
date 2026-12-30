public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountUnificationAccountControllerLosses: Hashable, Sendable, JSON.Coded {
        public var payments: Stripe.AccountUnificationAccountControllerLosses.Payments

        public init(payments: Stripe.AccountUnificationAccountControllerLosses.Payments) {
            self.payments = payments
        }
    }
}

extension Stripe.AccountUnificationAccountControllerLosses.Payments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application": .application
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "application"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountUnificationAccountControllerLosses {
    public enum Payments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case stripe
        case other(String)
    }
}
