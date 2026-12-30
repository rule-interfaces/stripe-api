public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedAccountOptionsCommon: Hashable, Sendable, JSON.Coded {
        public var filters: Stripe.PaymentFlowsPrivatePaymentMethodsFinancialConnectionsCommonLinkedAccountOptionsFilters?
        public var permissions: [Stripe.LinkedAccountOptionsCommon.Permissions]?
        public var prefetch: [Stripe.LinkedAccountOptionsCommon.Prefetch]?
        public var returnUrl: String?

        public init(
            filters: Stripe.PaymentFlowsPrivatePaymentMethodsFinancialConnectionsCommonLinkedAccountOptionsFilters? = nil,
            permissions: [Stripe.LinkedAccountOptionsCommon.Permissions]? = nil,
            prefetch: [Stripe.LinkedAccountOptionsCommon.Prefetch]? = nil,
            returnUrl: String? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
            self.returnUrl = returnUrl
        }
    }
}

extension Stripe.LinkedAccountOptionsCommon.Permissions {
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

extension Stripe.LinkedAccountOptionsCommon.Prefetch {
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

extension Stripe.LinkedAccountOptionsCommon {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod
        case transactions
        case other(String)
    }
}

extension Stripe.LinkedAccountOptionsCommon {
    public enum Prefetch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balances
        case ownership
        case transactions
        case other(String)
    }
}
