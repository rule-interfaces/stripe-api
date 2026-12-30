public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsPix: Hashable, Sendable, JSON.Coded {
        public var amountIncludesIof: Stripe.PaymentMethodOptionsPix.AmountIncludesIof?
        public var expiresAfterSeconds: Int64?
        public var expiresAt: Int64?
        public var mandateOptions: Stripe.PaymentMethodOptionsMandateOptionsPix?
        public var setupFutureUsage: Stripe.PaymentMethodOptionsPix.SetupFutureUsage?

        public init(
            amountIncludesIof: Stripe.PaymentMethodOptionsPix.AmountIncludesIof? = nil,
            expiresAfterSeconds: Int64? = nil,
            expiresAt: Int64? = nil,
            mandateOptions: Stripe.PaymentMethodOptionsMandateOptionsPix? = nil,
            setupFutureUsage: Stripe.PaymentMethodOptionsPix.SetupFutureUsage? = nil
        ) {
            self.amountIncludesIof = amountIncludesIof
            self.expiresAfterSeconds = expiresAfterSeconds
            self.expiresAt = expiresAt
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.PaymentMethodOptionsPix.AmountIncludesIof {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodOptionsPix.SetupFutureUsage {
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

extension Stripe.PaymentMethodOptionsPix {
    public enum AmountIncludesIof: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case other(String)
    }
}

extension Stripe.PaymentMethodOptionsPix {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case other(String)
    }
}
