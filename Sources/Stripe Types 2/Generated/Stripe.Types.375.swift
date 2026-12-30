public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalResourceScheduleUpdateAtPeriodEndCondition: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.PortalResourceScheduleUpdateAtPeriodEndCondition.TypeValue

        public init(type: Stripe.PortalResourceScheduleUpdateAtPeriodEndCondition.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.PortalResourceScheduleUpdateAtPeriodEndCondition.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "decreasing_item_amount": .decreasingItemAmount
            case "shortening_interval": .shorteningInterval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decreasingItemAmount: "decreasing_item_amount"
        case .shorteningInterval: "shortening_interval"
        case .other(let value): value
        }
    }
}

extension Stripe.PortalResourceScheduleUpdateAtPeriodEndCondition {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decreasingItemAmount
        case shorteningInterval
        case other(String)
    }
}
