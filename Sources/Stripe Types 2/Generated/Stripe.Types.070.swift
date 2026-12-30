public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recurring: Hashable, Sendable, JSON.Coded {
        public var interval: Stripe.Recurring.Interval
        public var intervalCount: Int64
        public var usageType: Stripe.Recurring.UsageType
        public var meter: String?

        public init(interval: Stripe.Recurring.Interval, intervalCount: Int64, usageType: Stripe.Recurring.UsageType, meter: String? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
            self.usageType = usageType
            self.meter = meter
        }
    }
}

extension Stripe.Recurring.Interval {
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

extension Stripe.Recurring.UsageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "licensed": .licensed
            case "metered": .metered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .licensed: "licensed"
        case .metered: "metered"
        case .other(let value): value
        }
    }
}

extension Stripe.Recurring {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case month
        case week
        case year
        case other(String)
    }
}

extension Stripe.Recurring {
    public enum UsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case licensed
        case metered
        case other(String)
    }
}
