public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutFinancialConnectionsPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var filters: Stripe.CheckoutFinancialConnectionsPaymentMethodOptionsFilters?
        public var permissions: [Stripe.CheckoutFinancialConnectionsPaymentMethodOptions.Permissions]?
        public var prefetch: [Stripe.CheckoutFinancialConnectionsPaymentMethodOptions.Prefetch]?
        public var returnUrl: String?

        public init(
            filters: Stripe.CheckoutFinancialConnectionsPaymentMethodOptionsFilters? = nil,
            permissions: [Stripe.CheckoutFinancialConnectionsPaymentMethodOptions.Permissions]? = nil,
            prefetch: [Stripe.CheckoutFinancialConnectionsPaymentMethodOptions.Prefetch]? = nil,
            returnUrl: String? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
            self.returnUrl = returnUrl
        }
    }
}

extension Stripe.CheckoutFinancialConnectionsPaymentMethodOptions.Permissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balances": .balances
            case "ownership": .ownership
            case "payment_method": .paymentMethod
            case "transactions": .transactions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balances: "balances"
        case .ownership: "ownership"
        case .paymentMethod: "payment_method"
        case .transactions: "transactions"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutFinancialConnectionsPaymentMethodOptions.Prefetch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balances": .balances
            case "ownership": .ownership
            case "transactions": .transactions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balances: "balances"
        case .ownership: "ownership"
        case .transactions: "transactions"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutFinancialConnectionsPaymentMethodOptions {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod
        case transactions
        case other(String)
    }
}

extension Stripe.CheckoutFinancialConnectionsPaymentMethodOptions {
    public enum Prefetch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balances
        case ownership
        case transactions
        case other(String)
    }
}
