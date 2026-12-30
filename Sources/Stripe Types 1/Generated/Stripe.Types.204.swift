public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPrivatePaymentMethodsNaverPayPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.PaymentFlowsPrivatePaymentMethodsNaverPayPaymentMethodOptions.SetupFutureUsage?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.PaymentFlowsPrivatePaymentMethodsNaverPayPaymentMethodOptions.SetupFutureUsage? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.PaymentFlowsPrivatePaymentMethodsNaverPayPaymentMethodOptions.SetupFutureUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "off_session": .offSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .offSession: "off_session"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentFlowsPrivatePaymentMethodsNaverPayPaymentMethodOptions {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case other(String)
    }
}
