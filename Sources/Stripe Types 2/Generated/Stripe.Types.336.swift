public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceCardRestrictions: Hashable, Sendable, JSON.Coded {
        public var brandsBlocked: [Stripe.PaymentLinksResourceCardRestrictions.BrandsBlocked]

        public init(brandsBlocked: [Stripe.PaymentLinksResourceCardRestrictions.BrandsBlocked]) {
            self.brandsBlocked = brandsBlocked
        }
    }
}

extension Stripe.PaymentLinksResourceCardRestrictions.BrandsBlocked {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "american_express": .americanExpress
            case "discover_global_network": .discoverGlobalNetwork
            case "mastercard": .mastercard
            case "visa": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .americanExpress: "american_express"
        case .discoverGlobalNetwork: "discover_global_network"
        case .mastercard: "mastercard"
        case .visa: "visa"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentLinksResourceCardRestrictions {
    public enum BrandsBlocked: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case americanExpress
        case discoverGlobalNetwork
        case mastercard
        case visa
        case other(String)
    }
}
