public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateOptionsUpi: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var amountType: Stripe.MandateOptionsUpi.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(amount: Int64? = nil, amountType: Stripe.MandateOptionsUpi.AmountType? = nil, description: String? = nil, endDate: Int64? = nil) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension Stripe.MandateOptionsUpi.AmountType {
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

extension Stripe.MandateOptionsUpi {
    public enum AmountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case maximum
        case other(String)
    }
}
