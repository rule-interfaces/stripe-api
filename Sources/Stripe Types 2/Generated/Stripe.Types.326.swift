public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentPaymentMethodOptionsMandateOptionsAcssDebit: Hashable, Sendable, JSON.Coded {
        public var customMandateUrl: String?
        public var intervalDescription: String?
        public var paymentSchedule: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsAcssDebit.PaymentSchedule?
        public var transactionType: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsAcssDebit.TransactionType?

        public init(
            customMandateUrl: String? = nil,
            intervalDescription: String? = nil,
            paymentSchedule: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsAcssDebit.PaymentSchedule? = nil,
            transactionType: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsAcssDebit.TransactionType? = nil
        ) {
            self.customMandateUrl = customMandateUrl
            self.intervalDescription = intervalDescription
            self.paymentSchedule = paymentSchedule
            self.transactionType = transactionType
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsAcssDebit.PaymentSchedule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "combined": .combined
            case "interval": .interval
            case "sporadic": .sporadic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .combined: "combined"
        case .interval: "interval"
        case .sporadic: "sporadic"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsAcssDebit.TransactionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "business": .business
            case "personal": .personal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "business"
        case .personal: "personal"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsAcssDebit {
    public enum PaymentSchedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case combined
        case interval
        case sporadic
        case other(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsAcssDebit {
    public enum TransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case personal
        case other(String)
    }
}
