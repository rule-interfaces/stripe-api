public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutBacsDebitPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.CheckoutPaymentMethodOptionsMandateOptionsBacsDebit?
        public var setupFutureUsage: Stripe.CheckoutBacsDebitPaymentMethodOptions.SetupFutureUsage?
        public var targetDate: String?

        public init(
            mandateOptions: Stripe.CheckoutPaymentMethodOptionsMandateOptionsBacsDebit? = nil,
            setupFutureUsage: Stripe.CheckoutBacsDebitPaymentMethodOptions.SetupFutureUsage? = nil,
            targetDate: String? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}

extension Stripe.CheckoutBacsDebitPaymentMethodOptions.SetupFutureUsage {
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

extension Stripe.CheckoutBacsDebitPaymentMethodOptions {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case onSession
        case other(String)
    }
}
