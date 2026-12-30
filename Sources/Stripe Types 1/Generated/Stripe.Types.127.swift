public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutPaypalPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?
        public var preferredLocale: String?
        public var reference: String?
        public var setupFutureUsage: Stripe.CheckoutPaypalPaymentMethodOptions.SetupFutureUsage?

        public init(captureMethod: String? = nil, preferredLocale: String? = nil, reference: String? = nil, setupFutureUsage: Stripe.CheckoutPaypalPaymentMethodOptions.SetupFutureUsage? = nil) {
            self.captureMethod = captureMethod
            self.preferredLocale = preferredLocale
            self.reference = reference
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.CheckoutPaypalPaymentMethodOptions.SetupFutureUsage {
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

extension Stripe.CheckoutPaypalPaymentMethodOptions {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case other(String)
    }
}
