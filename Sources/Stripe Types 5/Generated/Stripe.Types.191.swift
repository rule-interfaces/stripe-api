public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentPaymentMethodOptionsPayto: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto?
        public var setupFutureUsage: Stripe.PaymentIntentPaymentMethodOptionsPayto.SetupFutureUsage?

        public init(mandateOptions: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto? = nil, setupFutureUsage: Stripe.PaymentIntentPaymentMethodOptionsPayto.SetupFutureUsage? = nil) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsPayto.SetupFutureUsage {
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

extension Stripe.PaymentIntentPaymentMethodOptionsPayto {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case other(String)
    }
}
