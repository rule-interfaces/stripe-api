public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptions: Hashable, Sendable, JSON.Coded {
        public var filters: Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptionsFilters?
        public var permissions: [Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptions.Permissions]?
        public var prefetch: [Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptions.Prefetch]?

        public init(
            filters: Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptionsFilters? = nil,
            permissions: [Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptions.Permissions]? = nil,
            prefetch: [Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptions.Prefetch]? = nil
        ) {
            self.filters = filters
            self.permissions = permissions
            self.prefetch = prefetch
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptions.Permissions {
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

extension Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptions.Prefetch {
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

extension Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptions {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod
        case transactions
        case other(String)
    }
}

extension Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptions {
    public enum Prefetch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balances
        case ownership
        case transactions
        case other(String)
    }
}
