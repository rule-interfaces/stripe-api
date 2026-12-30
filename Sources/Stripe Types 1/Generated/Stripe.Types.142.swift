public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPrivatePaymentMethodsCardPresentCommonWallet: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.PaymentFlowsPrivatePaymentMethodsCardPresentCommonWallet.TypeValue

        public init(type: Stripe.PaymentFlowsPrivatePaymentMethodsCardPresentCommonWallet.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.PaymentFlowsPrivatePaymentMethodsCardPresentCommonWallet.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apple_pay": .applePay
            case "google_pay": .googlePay
            case "samsung_pay": .samsungPay
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applePay: "apple_pay"
        case .googlePay: "google_pay"
        case .samsungPay: "samsung_pay"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsPrivatePaymentMethodsCardPresentCommonWallet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applePay
        case googlePay
        case samsungPay
        case unknown
        case other(String)
    }
}
