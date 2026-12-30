public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectAccountReference: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.ConnectAccountReference.TypeValue
        public var account: Stripe.Expandable<Stripe.Account>?

        public init(type: Stripe.ConnectAccountReference.TypeValue, account: Stripe.Expandable<Stripe.Account>? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension Stripe.ConnectAccountReference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "self": .`self`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .`self`: "self"
        case .other(let value): value
        }
    }
}

extension Stripe.ConnectAccountReference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case `self`
        case other(String)
    }
}
