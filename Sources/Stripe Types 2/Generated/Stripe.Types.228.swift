public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentPaymentMethodOptionsLink: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: Stripe.PaymentIntentPaymentMethodOptionsLink.SetupFutureUsage?

        public init(captureMethod: String? = nil, setupFutureUsage: Stripe.PaymentIntentPaymentMethodOptionsLink.SetupFutureUsage? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsLink.SetupFutureUsage {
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

extension Stripe.PaymentIntentPaymentMethodOptionsLink {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case other(String)
    }
}
