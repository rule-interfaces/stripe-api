public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptionsFilters: Hashable, Sendable, JSON.Coded {
        public var accountSubcategories: [Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptionsFilters.AccountSubcategories]?

        public init(accountSubcategories: [Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptionsFilters.AccountSubcategories]? = nil) {
            self.accountSubcategories = accountSubcategories
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptionsFilters.AccountSubcategories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checking": .checking
            case "savings": .savings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "checking"
        case .savings: "savings"
        case .other(let value): value
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptionsFilters {
    public enum AccountSubcategories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}
