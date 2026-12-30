public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentPaymentMethodOptionsMandateOptionsPayto: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var amountType: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto.AmountType?
        public var endDate: String?
        public var paymentSchedule: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto.PaymentSchedule?
        public var paymentsPerPeriod: Int64?
        public var purpose: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto.Purpose?

        public init(
            amount: Int64? = nil,
            amountType: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto.AmountType? = nil,
            endDate: String? = nil,
            paymentSchedule: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto.PaymentSchedule? = nil,
            paymentsPerPeriod: Int64? = nil,
            purpose: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto.Purpose? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.paymentsPerPeriod = paymentsPerPeriod
            self.purpose = purpose
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto.AmountType {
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

extension Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto.PaymentSchedule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adhoc": .adhoc
            case "annual": .annual
            case "daily": .daily
            case "fortnightly": .fortnightly
            case "monthly": .monthly
            case "quarterly": .quarterly
            case "semi_annual": .semiAnnual
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adhoc: "adhoc"
        case .annual: "annual"
        case .daily: "daily"
        case .fortnightly: "fortnightly"
        case .monthly: "monthly"
        case .quarterly: "quarterly"
        case .semiAnnual: "semi_annual"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dependant_support": .dependantSupport
            case "government": .government
            case "loan": .loan
            case "mortgage": .mortgage
            case "other": .other
            case "pension": .pension
            case "personal": .personal
            case "retail": .retail
            case "salary": .salary
            case "tax": .tax
            case "utility": .utility
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dependantSupport: "dependant_support"
        case .government: "government"
        case .loan: "loan"
        case .mortgage: "mortgage"
        case .other: "other"
        case .pension: "pension"
        case .personal: "personal"
        case .retail: "retail"
        case .salary: "salary"
        case .tax: "tax"
        case .utility: "utility"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto {
    public enum AmountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case maximum
        case other(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto {
    public enum PaymentSchedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case annual
        case daily
        case fortnightly
        case monthly
        case quarterly
        case semiAnnual
        case weekly
        case other(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsPayto {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dependantSupport
        case government
        case loan
        case mortgage
        case other
        case pension
        case personal
        case retail
        case salary
        case tax
        case utility
        case otherValue(String)
    }
}
