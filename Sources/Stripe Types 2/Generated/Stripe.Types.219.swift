public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsBoleto: Hashable, Sendable, JSON.Coded {
        public var expiresAfterDays: Int64
        public var setupFutureUsage: Stripe.PaymentMethodOptionsBoleto.SetupFutureUsage?

        public init(expiresAfterDays: Int64, setupFutureUsage: Stripe.PaymentMethodOptionsBoleto.SetupFutureUsage? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.PaymentMethodOptionsBoleto.SetupFutureUsage {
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

extension Stripe.PaymentMethodOptionsBoleto {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case onSession
        case other(String)
    }
}
