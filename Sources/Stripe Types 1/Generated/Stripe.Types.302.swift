public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceMandateOptionsPayto: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var amountType: Stripe.InvoiceMandateOptionsPayto.AmountType?
        public var purpose: Stripe.InvoiceMandateOptionsPayto.Purpose?

        public init(amount: Int64? = nil, amountType: Stripe.InvoiceMandateOptionsPayto.AmountType? = nil, purpose: Stripe.InvoiceMandateOptionsPayto.Purpose? = nil) {
            self.amount = amount
            self.amountType = amountType
            self.purpose = purpose
        }
    }
}

extension Stripe.InvoiceMandateOptionsPayto.AmountType {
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

extension Stripe.InvoiceMandateOptionsPayto.Purpose {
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

extension Stripe.InvoiceMandateOptionsPayto {
    public enum AmountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case maximum
        case other(String)
    }
}

extension Stripe.InvoiceMandateOptionsPayto {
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
