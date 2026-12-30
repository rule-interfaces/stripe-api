public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutAcssDebitMandateOptions: Hashable, Sendable, JSON.Coded {
        public var customMandateUrl: String?
        public var defaultFor: [Stripe.CheckoutAcssDebitMandateOptions.DefaultFor]?
        public var intervalDescription: String?
        public var paymentSchedule: Stripe.CheckoutAcssDebitMandateOptions.PaymentSchedule?
        public var transactionType: Stripe.CheckoutAcssDebitMandateOptions.TransactionType?

        public init(
            customMandateUrl: String? = nil,
            defaultFor: [Stripe.CheckoutAcssDebitMandateOptions.DefaultFor]? = nil,
            intervalDescription: String? = nil,
            paymentSchedule: Stripe.CheckoutAcssDebitMandateOptions.PaymentSchedule? = nil,
            transactionType: Stripe.CheckoutAcssDebitMandateOptions.TransactionType? = nil
        ) {
            self.customMandateUrl = customMandateUrl
            self.defaultFor = defaultFor
            self.intervalDescription = intervalDescription
            self.paymentSchedule = paymentSchedule
            self.transactionType = transactionType
        }
    }
}

extension Stripe.CheckoutAcssDebitMandateOptions.DefaultFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invoice": .invoice
            case "subscription": .subscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoice: "invoice"
        case .subscription: "subscription"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutAcssDebitMandateOptions.PaymentSchedule {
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

extension Stripe.CheckoutAcssDebitMandateOptions.TransactionType {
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

extension Stripe.CheckoutAcssDebitMandateOptions {
    public enum DefaultFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoice
        case subscription
        case other(String)
    }
}

extension Stripe.CheckoutAcssDebitMandateOptions {
    public enum PaymentSchedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case combined
        case interval
        case sporadic
        case other(String)
    }
}

extension Stripe.CheckoutAcssDebitMandateOptions {
    public enum TransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case personal
        case other(String)
    }
}
