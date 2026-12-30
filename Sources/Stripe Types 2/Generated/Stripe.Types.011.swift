public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretServiceResourceScope: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.SecretServiceResourceScope.TypeValue
        public var user: String?

        public init(type: Stripe.SecretServiceResourceScope.TypeValue, user: String? = nil) {
            self.type = type
            self.user = user
        }
    }
}

extension Stripe.SecretServiceResourceScope.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Stripe.SecretServiceResourceScope {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case user
        case other(String)
    }
}
