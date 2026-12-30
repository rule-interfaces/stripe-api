public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsUpi: Hashable, Sendable, JSON.Coded {
        public var setupFutureUsage: Stripe.PaymentMethodOptionsUpi.SetupFutureUsage?

        public init(setupFutureUsage: Stripe.PaymentMethodOptionsUpi.SetupFutureUsage? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.PaymentMethodOptionsUpi.SetupFutureUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off_session": .offSession
            case "on_session": .onSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .offSession: "off_session"
        case .onSession: "on_session"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodOptionsUpi {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case offSession
        case onSession
        case other(String)
    }
}
