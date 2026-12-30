public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentPaymentMethodOptionsMandateOptionsPayto: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var amountType: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto.AmountType?
        public var endDate: String?
        public var paymentSchedule: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto.PaymentSchedule?
        public var paymentsPerPeriod: Int64?
        public var purpose: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto.Purpose?
        public var startDate: String?

        public init(
            amount: Int64? = nil,
            amountType: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto.AmountType? = nil,
            endDate: String? = nil,
            paymentSchedule: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto.PaymentSchedule? = nil,
            paymentsPerPeriod: Int64? = nil,
            purpose: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto.Purpose? = nil,
            startDate: String? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.endDate = endDate
            self.paymentSchedule = paymentSchedule
            self.paymentsPerPeriod = paymentsPerPeriod
            self.purpose = purpose
            self.startDate = startDate
        }
    }
}

extension Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto.AmountType {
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

extension Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto.PaymentSchedule {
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

extension Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto.Purpose {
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

extension Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto {
    public enum AmountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case maximum
        case other(String)
    }
}

extension Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto {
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

extension Stripe.SetupIntentPaymentMethodOptionsMandateOptionsPayto {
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
