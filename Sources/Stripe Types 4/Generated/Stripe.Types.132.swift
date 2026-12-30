public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPaypaySiteSettings: Hashable, Sendable, JSON.Coded {
        public var accessible: JSON?
        public var inDevelopment: Stripe.AccountPaypaySiteInDevelopmentSettings?
        public var restricted: Stripe.AccountPaypaySiteRestrictedSettings?
        public var type: Stripe.AccountPaypaySiteSettings.TypeValue?

        public init(
            accessible: JSON? = nil,
            inDevelopment: Stripe.AccountPaypaySiteInDevelopmentSettings? = nil,
            restricted: Stripe.AccountPaypaySiteRestrictedSettings? = nil,
            type: Stripe.AccountPaypaySiteSettings.TypeValue? = nil
        ) {
            self.accessible = accessible
            self.inDevelopment = inDevelopment
            self.restricted = restricted
            self.type = type
        }
    }
}

extension Stripe.AccountPaypaySiteSettings.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accessible": .accessible
            case "in_development": .inDevelopment
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessible: "accessible"
        case .inDevelopment: "in_development"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountPaypaySiteSettings {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessible
        case inDevelopment
        case restricted
        case other(String)
    }
}
