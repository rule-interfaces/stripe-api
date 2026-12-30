public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutBancontactPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var setupFutureUsage: Stripe.CheckoutBancontactPaymentMethodOptions.SetupFutureUsage?

        public init(setupFutureUsage: Stripe.CheckoutBancontactPaymentMethodOptions.SetupFutureUsage? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.CheckoutBancontactPaymentMethodOptions.SetupFutureUsage {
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

extension Stripe.CheckoutBancontactPaymentMethodOptions {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case other(String)
    }
}
