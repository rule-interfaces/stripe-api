public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentPaymentMethodOptionsBacsDebit: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsBacsDebit?
        public var setupFutureUsage: Stripe.PaymentIntentPaymentMethodOptionsBacsDebit.SetupFutureUsage?
        public var targetDate: String?

        public init(
            mandateOptions: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsBacsDebit? = nil,
            setupFutureUsage: Stripe.PaymentIntentPaymentMethodOptionsBacsDebit.SetupFutureUsage? = nil,
            targetDate: String? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsBacsDebit.SetupFutureUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "off_session": .offSession
            case "on_session": .onSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .offSession: "off_session"
        case .onSession: "on_session"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsBacsDebit {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case onSession
        case other(String)
    }
}
