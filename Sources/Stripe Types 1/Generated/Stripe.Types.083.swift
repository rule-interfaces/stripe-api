public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsAutomaticPaymentMethodsPaymentIntent: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var allowRedirects: Stripe.PaymentFlowsAutomaticPaymentMethodsPaymentIntent.AllowRedirects?

        public init(enabled: Bool, allowRedirects: Stripe.PaymentFlowsAutomaticPaymentMethodsPaymentIntent.AllowRedirects? = nil) {
            self.enabled = enabled
            self.allowRedirects = allowRedirects
        }
    }
}

extension Stripe.PaymentFlowsAutomaticPaymentMethodsPaymentIntent.AllowRedirects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsAutomaticPaymentMethodsPaymentIntent {
    public enum AllowRedirects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case other(String)
    }
}
