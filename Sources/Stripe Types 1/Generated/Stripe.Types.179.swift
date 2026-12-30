public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateAcssDebit: Hashable, Sendable, JSON.Coded {
        public var paymentSchedule: Stripe.MandateAcssDebit.PaymentSchedule
        public var transactionType: Stripe.MandateAcssDebit.TransactionType
        public var defaultFor: [Stripe.MandateAcssDebit.DefaultFor]?
        public var intervalDescription: String?

        public init(
            paymentSchedule: Stripe.MandateAcssDebit.PaymentSchedule,
            transactionType: Stripe.MandateAcssDebit.TransactionType,
            defaultFor: [Stripe.MandateAcssDebit.DefaultFor]? = nil,
            intervalDescription: String? = nil
        ) {
            self.paymentSchedule = paymentSchedule
            self.transactionType = transactionType
            self.defaultFor = defaultFor
            self.intervalDescription = intervalDescription
        }
    }
}

extension Stripe.MandateAcssDebit.DefaultFor {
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

extension Stripe.MandateAcssDebit.PaymentSchedule {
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

extension Stripe.MandateAcssDebit.TransactionType {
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

extension Stripe.MandateAcssDebit {
    public enum DefaultFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoice
        case subscription
        case other(String)
    }
}

extension Stripe.MandateAcssDebit {
    public enum PaymentSchedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case combined
        case interval
        case sporadic
        case other(String)
    }
}

extension Stripe.MandateAcssDebit {
    public enum TransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case personal
        case other(String)
    }
}
