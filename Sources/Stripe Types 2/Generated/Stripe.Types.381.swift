public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPaymentMethodOptionsMandateOptionsPix: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var amountIncludesIof: Stripe.SubscriptionPaymentMethodOptionsMandateOptionsPix.AmountIncludesIof?
        public var endDate: String?
        public var paymentSchedule: Stripe.SubscriptionPaymentMethodOptionsMandateOptionsPix.PaymentSchedule?

        public init(
            amount: Int64? = nil,
            amountIncludesIof: Stripe.SubscriptionPaymentMethodOptionsMandateOptionsPix.AmountIncludesIof? = nil,
            endDate: String? = nil,
            paymentSchedule: Stripe.SubscriptionPaymentMethodOptionsMandateOptionsPix.PaymentSchedule? = nil
        ) {
            self.amount = amount
            self.amountIncludesIof = amountIncludesIof
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
        }
    }
}

extension Stripe.SubscriptionPaymentMethodOptionsMandateOptionsPix.AmountIncludesIof {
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

extension Stripe.SubscriptionPaymentMethodOptionsMandateOptionsPix.PaymentSchedule {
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

extension Stripe.SubscriptionPaymentMethodOptionsMandateOptionsPix {
    public enum AmountIncludesIof: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case other(String)
    }
}

extension Stripe.SubscriptionPaymentMethodOptionsMandateOptionsPix {
    public enum PaymentSchedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case halfyearly
        case monthly
        case quarterly
        case weekly
        case yearly
        case other(String)
    }
}
