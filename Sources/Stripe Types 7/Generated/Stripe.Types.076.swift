public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxIDsOwner: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TaxIDsOwner.TypeValue
        public var account: Stripe.Expandable<Stripe.Account>?
        public var application: Stripe.Expandable<Stripe.Application>?
        public var customer: Stripe.Expandable<Stripe.Customer>?
        public var customerAccount: String?

        public init(
            type: Stripe.TaxIDsOwner.TypeValue,
            account: Stripe.Expandable<Stripe.Account>? = nil,
            application: Stripe.Expandable<Stripe.Application>? = nil,
            customer: Stripe.Expandable<Stripe.Customer>? = nil,
            customerAccount: String? = nil
        ) {
            self.type = type
            self.account = account
            self.application = application
            self.customer = customer
            self.customerAccount = customerAccount
        }
    }
}

extension Stripe.TaxIDsOwner.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "application": .application
            case "customer": .customer
            case "self": .`self`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .application: "application"
        case .customer: "customer"
        case .`self`: "self"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxIDsOwner {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case application
        case customer
        case `self`
        case other(String)
    }
}
