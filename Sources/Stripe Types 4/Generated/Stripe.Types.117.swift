public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutUpiPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.MandateOptionsUpi?
        public var setupFutureUsage: Stripe.CheckoutUpiPaymentMethodOptions.SetupFutureUsage?

        public init(mandateOptions: Stripe.MandateOptionsUpi? = nil, setupFutureUsage: Stripe.CheckoutUpiPaymentMethodOptions.SetupFutureUsage? = nil) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.CheckoutUpiPaymentMethodOptions.SetupFutureUsage {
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

extension Stripe.CheckoutUpiPaymentMethodOptions {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case onSession
        case other(String)
    }
}
