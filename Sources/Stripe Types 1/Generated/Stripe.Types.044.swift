public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingMeterResourceAggregationSettings: Hashable, Sendable, JSON.Coded {
        public var formula: Stripe.BillingMeterResourceAggregationSettings.Formula

        public init(formula: Stripe.BillingMeterResourceAggregationSettings.Formula) {
            self.formula = formula
        }
    }
}

extension Stripe.BillingMeterResourceAggregationSettings.Formula {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "last": .last
            case "sum": .sum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .last: "last"
        case .sum: "sum"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingMeterResourceAggregationSettings {
    public enum Formula: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case last
        case sum
        case other(String)
    }
}
