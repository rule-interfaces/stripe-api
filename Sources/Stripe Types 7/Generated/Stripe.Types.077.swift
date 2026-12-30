public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceAccountholder: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.BankConnectionsResourceAccountholder.TypeValue
        public var account: Stripe.Expandable<Stripe.Account>?
        public var customer: Stripe.Expandable<Stripe.Customer>?
        public var customerAccount: String?

        public init(
            type: Stripe.BankConnectionsResourceAccountholder.TypeValue,
            account: Stripe.Expandable<Stripe.Account>? = nil,
            customer: Stripe.Expandable<Stripe.Customer>? = nil,
            customerAccount: String? = nil
        ) {
            self.type = type
            self.account = account
            self.customer = customer
            self.customerAccount = customerAccount
        }
    }
}

extension Stripe.BankConnectionsResourceAccountholder.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "customer": .customer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .customer: "customer"
        case .other(let value): value
        }
    }
}

extension Stripe.BankConnectionsResourceAccountholder {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case customer
        case other(String)
    }
}
