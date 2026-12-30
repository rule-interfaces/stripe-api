public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenCardWalletApplePay: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TokenCardWalletApplePay.TypeValue

        public init(type: Stripe.TokenCardWalletApplePay.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.TokenCardWalletApplePay.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apple_pay": .applePay
            case "apple_pay_later": .applePayLater
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applePay: "apple_pay"
        case .applePayLater: "apple_pay_later"
        case .other(let value): value
        }
    }
}

extension Stripe.TokenCardWalletApplePay {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applePay
        case applePayLater
        case other(String)
    }
}
