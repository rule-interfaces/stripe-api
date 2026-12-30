public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateUpi: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var amountType: Stripe.MandateUpi.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(amount: Int64? = nil, amountType: Stripe.MandateUpi.AmountType? = nil, description: String? = nil, endDate: Int64? = nil) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension Stripe.MandateUpi.AmountType {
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

extension Stripe.MandateUpi {
    public enum AmountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case maximum
        case other(String)
    }
}
