public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPendingInvoiceItemInterval: Hashable, Sendable, JSON.Coded {
        public var interval: Stripe.SubscriptionPendingInvoiceItemInterval.Interval
        public var intervalCount: Int64

        public init(interval: Stripe.SubscriptionPendingInvoiceItemInterval.Interval, intervalCount: Int64) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension Stripe.SubscriptionPendingInvoiceItemInterval.Interval {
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

extension Stripe.SubscriptionPendingInvoiceItemInterval {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case month
        case week
        case year
        case other(String)
    }
}
