public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceExpiry: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.ThreeDSecureStandaloneResourceExpiry.TypeValue
        public var date: String?

        public init(type: Stripe.ThreeDSecureStandaloneResourceExpiry.TypeValue, date: String? = nil) {
            self.type = type
            self.date = date
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceExpiry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "date": .date
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .date: "date"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceExpiry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case date
        case never
        case other(String)
    }
}
