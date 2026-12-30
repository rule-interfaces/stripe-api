public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandatePix: Hashable, Sendable, JSON.Coded {
        public var amountIncludesIof: Stripe.MandatePix.AmountIncludesIof?
        public var amountType: Stripe.MandatePix.AmountType?
        public var endDate: String?
        public var paymentSchedule: Stripe.MandatePix.PaymentSchedule?
        public var reference: String?
        public var startDate: String?

        public init(
            amountIncludesIof: Stripe.MandatePix.AmountIncludesIof? = nil,
            amountType: Stripe.MandatePix.AmountType? = nil,
            endDate: String? = nil,
            paymentSchedule: Stripe.MandatePix.PaymentSchedule? = nil,
            reference: String? = nil,
            startDate: String? = nil
        ) {
            self.amountIncludesIof = amountIncludesIof
            self.amountType = amountType
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.reference = reference
            self.startDate = startDate
        }
    }
}

extension Stripe.MandatePix.AmountIncludesIof {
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

extension Stripe.MandatePix.AmountType {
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

extension Stripe.MandatePix.PaymentSchedule {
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

extension Stripe.MandatePix {
    public enum AmountIncludesIof: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case other(String)
    }
}

extension Stripe.MandatePix {
    public enum AmountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case maximum
        case other(String)
    }
}

extension Stripe.MandatePix {
    public enum PaymentSchedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case halfyearly
        case monthly
        case quarterly
        case weekly
        case yearly
        case other(String)
    }
}
