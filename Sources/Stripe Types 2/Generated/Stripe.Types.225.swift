public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsKlarna: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?
        public var preferredLocale: String?
        public var setupFutureUsage: Stripe.PaymentMethodOptionsKlarna.SetupFutureUsage?

        public init(captureMethod: String? = nil, preferredLocale: String? = nil, setupFutureUsage: Stripe.PaymentMethodOptionsKlarna.SetupFutureUsage? = nil) {
            self.captureMethod = captureMethod
            self.preferredLocale = preferredLocale
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.PaymentMethodOptionsKlarna.SetupFutureUsage {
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

extension Stripe.PaymentMethodOptionsKlarna {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case onSession
        case other(String)
    }
}
