public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotesResourceRecurring: Hashable, Sendable, JSON.Coded {
        public var amountSubtotal: Int64
        public var amountTotal: Int64
        public var interval: Stripe.QuotesResourceRecurring.Interval
        public var intervalCount: Int64
        public var totalDetails: Stripe.QuotesResourceTotalDetails

        public init(amountSubtotal: Int64, amountTotal: Int64, interval: Stripe.QuotesResourceRecurring.Interval, intervalCount: Int64, totalDetails: Stripe.QuotesResourceTotalDetails) {
            self.amountSubtotal = amountSubtotal
            self.amountTotal = amountTotal
            self.interval = interval
            self.intervalCount = intervalCount
            self.totalDetails = totalDetails
        }
    }
}

extension Stripe.QuotesResourceRecurring.Interval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "month": .month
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
        case .week: "week"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Stripe.QuotesResourceRecurring {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case month
        case week
        case year
        case other(String)
    }
}
