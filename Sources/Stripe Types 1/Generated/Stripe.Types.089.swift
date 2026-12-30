public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsAutomaticPaymentMethodsSetupIntent: Hashable, Sendable, JSON.Coded {
        public var allowRedirects: Stripe.PaymentFlowsAutomaticPaymentMethodsSetupIntent.AllowRedirects?
        public var enabled: Bool?

        public init(allowRedirects: Stripe.PaymentFlowsAutomaticPaymentMethodsSetupIntent.AllowRedirects? = nil, enabled: Bool? = nil) {
            self.allowRedirects = allowRedirects
            self.enabled = enabled
        }
    }
}

extension Stripe.PaymentFlowsAutomaticPaymentMethodsSetupIntent.AllowRedirects {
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

extension Stripe.PaymentFlowsAutomaticPaymentMethodsSetupIntent {
    public enum AllowRedirects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case other(String)
    }
}
