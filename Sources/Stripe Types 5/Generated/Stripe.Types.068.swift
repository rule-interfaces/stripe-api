public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceBillingMode: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.SubscriptionsResourceBillingMode.TypeValue
        public var flexible: Stripe.SubscriptionsResourceBillingModeFlexible?
        public var updatedAt: Int64?

        public init(type: Stripe.SubscriptionsResourceBillingMode.TypeValue, flexible: Stripe.SubscriptionsResourceBillingModeFlexible? = nil, updatedAt: Int64? = nil) {
            self.type = type
            self.flexible = flexible
            self.updatedAt = updatedAt
        }
    }
}

extension Stripe.SubscriptionsResourceBillingMode.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "classic": .classic
            case "flexible": .flexible
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .classic: "classic"
        case .flexible: "flexible"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionsResourceBillingMode {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case classic
        case flexible
        case other(String)
    }
}
