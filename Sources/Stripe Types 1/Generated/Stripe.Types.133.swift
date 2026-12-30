public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutTwintPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var setupFutureUsage: Stripe.CheckoutTwintPaymentMethodOptions.SetupFutureUsage?

        public init(setupFutureUsage: Stripe.CheckoutTwintPaymentMethodOptions.SetupFutureUsage? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.CheckoutTwintPaymentMethodOptions.SetupFutureUsage {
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

extension Stripe.CheckoutTwintPaymentMethodOptions {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case other(String)
    }
}
