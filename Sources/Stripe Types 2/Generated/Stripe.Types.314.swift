public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsMandateOptionsPix: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var amountIncludesIof: Stripe.PaymentMethodOptionsMandateOptionsPix.AmountIncludesIof?
        public var amountType: Stripe.PaymentMethodOptionsMandateOptionsPix.AmountType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var endDate: String?
        public var paymentSchedule: Stripe.PaymentMethodOptionsMandateOptionsPix.PaymentSchedule?
        public var reference: String?
        public var startDate: String?

        public init(
            amount: Int64? = nil,
            amountIncludesIof: Stripe.PaymentMethodOptionsMandateOptionsPix.AmountIncludesIof? = nil,
            amountType: Stripe.PaymentMethodOptionsMandateOptionsPix.AmountType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            endDate: String? = nil,
            paymentSchedule: Stripe.PaymentMethodOptionsMandateOptionsPix.PaymentSchedule? = nil,
            reference: String? = nil,
            startDate: String? = nil
        ) {
            self.amount = amount
            self.amountIncludesIof = amountIncludesIof
            self.amountType = amountType
            self.currency = currency
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.reference = reference
            self.startDate = startDate
        }
    }
}

extension Stripe.PaymentMethodOptionsMandateOptionsPix.AmountIncludesIof {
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

extension Stripe.PaymentMethodOptionsMandateOptionsPix.AmountType {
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

extension Stripe.PaymentMethodOptionsMandateOptionsPix.PaymentSchedule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "halfyearly": .halfyearly
            case "monthly": .monthly
            case "quarterly": .quarterly
            case "weekly": .weekly
            case "yearly": .yearly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .halfyearly: "halfyearly"
        case .monthly: "monthly"
        case .quarterly: "quarterly"
        case .weekly: "weekly"
        case .yearly: "yearly"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodOptionsMandateOptionsPix {
    public enum AmountIncludesIof: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case other(String)
    }
}

extension Stripe.PaymentMethodOptionsMandateOptionsPix {
    public enum AmountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case maximum
        case other(String)
    }
}

extension Stripe.PaymentMethodOptionsMandateOptionsPix {
    public enum PaymentSchedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case halfyearly
        case monthly
        case quarterly
        case weekly
        case yearly
        case other(String)
    }
}
