public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupAttemptPaymentMethodDetailsCardWallet: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.SetupAttemptPaymentMethodDetailsCardWallet.TypeValue
        public var applePay: JSON?
        public var googlePay: JSON?

        public init(type: Stripe.SetupAttemptPaymentMethodDetailsCardWallet.TypeValue, applePay: JSON? = nil, googlePay: JSON? = nil) {
            self.type = type
            self.applePay = applePay
            self.googlePay = googlePay
        }
    }
}

extension Stripe.SetupAttemptPaymentMethodDetailsCardWallet.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apple_pay": .applePay
            case "google_pay": .googlePay
            case "link": .link
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applePay: "apple_pay"
        case .googlePay: "google_pay"
        case .link: "link"
        case .other(let value): value
        }
    }
}

extension Stripe.SetupAttemptPaymentMethodDetailsCardWallet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applePay
        case googlePay
        case link
        case other(String)
    }
}
