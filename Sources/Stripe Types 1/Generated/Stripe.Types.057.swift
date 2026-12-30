public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceLinkAccountSessionFilters: Hashable, Sendable, JSON.Coded {
        public var accountSubcategories: [Stripe.BankConnectionsResourceLinkAccountSessionFilters.AccountSubcategories]?
        public var country: String?
        public var requirePaymentMethodSupport: Stripe.BankConnectionsResourceLinkAccountSessionFilters.RequirePaymentMethodSupport?

        public init(
            accountSubcategories: [Stripe.BankConnectionsResourceLinkAccountSessionFilters.AccountSubcategories]? = nil,
            country: String? = nil,
            requirePaymentMethodSupport: Stripe.BankConnectionsResourceLinkAccountSessionFilters.RequirePaymentMethodSupport? = nil
        ) {
            self.accountSubcategories = accountSubcategories
            self.country = country
            self.requirePaymentMethodSupport = requirePaymentMethodSupport
        }
    }
}

extension Stripe.BankConnectionsResourceLinkAccountSessionFilters.AccountSubcategories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checking": .checking
            case "credit_card": .creditCard
            case "line_of_credit": .lineOfCredit
            case "mortgage": .mortgage
            case "savings": .savings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "checking"
        case .creditCard: "credit_card"
        case .lineOfCredit: "line_of_credit"
        case .mortgage: "mortgage"
        case .savings: "savings"
        case .other(let value): value
        }
    }
}

extension Stripe.BankConnectionsResourceLinkAccountSessionFilters.RequirePaymentMethodSupport {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "at_least_one": .atLeastOne
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .atLeastOne: "at_least_one"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Stripe.BankConnectionsResourceLinkAccountSessionFilters {
    public enum AccountSubcategories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case creditCard
        case lineOfCredit
        case mortgage
        case savings
        case other(String)
    }
}

extension Stripe.BankConnectionsResourceLinkAccountSessionFilters {
    public enum RequirePaymentMethodSupport: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case atLeastOne
        case none
        case other(String)
    }
}
