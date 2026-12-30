public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentPaymentMethodOptionsCardMandateOptions: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var amountType: Stripe.SetupIntentPaymentMethodOptionsCardMandateOptions.AmountType
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var interval: Stripe.SetupIntentPaymentMethodOptionsCardMandateOptions.Interval
        public var reference: String
        public var startDate: Int64
        public var description: String?
        public var endDate: Int64?
        public var intervalCount: Int64?
        public var supportedTypes: [String]?

        public init(
            amount: Int64,
            amountType: Stripe.SetupIntentPaymentMethodOptionsCardMandateOptions.AmountType,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            interval: Stripe.SetupIntentPaymentMethodOptionsCardMandateOptions.Interval,
            reference: String,
            startDate: Int64,
            description: String? = nil,
            endDate: Int64? = nil,
            intervalCount: Int64? = nil,
            supportedTypes: [String]? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.currency = currency
            self.interval = interval
            self.reference = reference
            self.startDate = startDate
            self.description = description
            self.endDate = endDate
            self.intervalCount = intervalCount
            self.supportedTypes = supportedTypes
        }
    }
}

extension Stripe.SetupIntentPaymentMethodOptionsCardMandateOptions.AmountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "maximum": .maximum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .maximum: "maximum"
        case .other(let value): value
        }
    }
}

extension Stripe.SetupIntentPaymentMethodOptionsCardMandateOptions.Interval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "month": .month
            case "sporadic": .sporadic
            case "week": .week
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .month: "month"
        case .sporadic: "sporadic"
        case .week: "week"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Stripe.SetupIntentPaymentMethodOptionsCardMandateOptions {
    public enum AmountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case maximum
        case other(String)
    }
}

extension Stripe.SetupIntentPaymentMethodOptionsCardMandateOptions {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case month
        case sporadic
        case week
        case year
        case other(String)
    }
}
