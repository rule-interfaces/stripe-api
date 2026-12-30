public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingRateDeliveryEstimateBound: Hashable, Sendable, JSON.Coded {
        public var unit: Stripe.ShippingRateDeliveryEstimateBound.Unit
        public var value: Int64

        public init(unit: Stripe.ShippingRateDeliveryEstimateBound.Unit, value: Int64) {
            self.unit = unit
            self.value = value
        }
    }
}

extension Stripe.ShippingRateDeliveryEstimateBound.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "business_day": .businessDay
            case "day": .day
            case "hour": .hour
            case "month": .month
            case "week": .week
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .businessDay: "business_day"
        case .day: "day"
        case .hour: "hour"
        case .month: "month"
        case .week: "week"
        case .other(let value): value
        }
    }
}

extension Stripe.ShippingRateDeliveryEstimateBound {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case businessDay
        case day
        case hour
        case month
        case week
        case other(String)
    }
}
