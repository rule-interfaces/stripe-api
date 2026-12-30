public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenCardWallet: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TokenCardWallet.TypeValue
        public var applePay: Stripe.TokenCardWalletApplePay?

        public init(type: Stripe.TokenCardWallet.TypeValue, applePay: Stripe.TokenCardWalletApplePay? = nil) {
            self.type = type
            self.applePay = applePay
        }
    }
}

extension Stripe.TokenCardWallet.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apple_pay": .applePay
            case "link": .link
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applePay: "apple_pay"
        case .link: "link"
        case .other(let value): value
        }
    }
}

extension Stripe.TokenCardWallet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applePay
        case link
        case other(String)
    }
}
