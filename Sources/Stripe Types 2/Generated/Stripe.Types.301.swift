public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferSchedule: Hashable, Sendable, JSON.Coded {
        public var delayDays: Int64
        public var interval: String
        public var monthlyAnchor: Int64?
        public var monthlyPayoutDays: [Int64]?
        public var weeklyAnchor: String?
        public var weeklyPayoutDays: [Stripe.TransferSchedule.WeeklyPayoutDays]?

        public init(
            delayDays: Int64,
            interval: String,
            monthlyAnchor: Int64? = nil,
            monthlyPayoutDays: [Int64]? = nil,
            weeklyAnchor: String? = nil,
            weeklyPayoutDays: [Stripe.TransferSchedule.WeeklyPayoutDays]? = nil
        ) {
            self.delayDays = delayDays
            self.interval = interval
            self.monthlyAnchor = monthlyAnchor
            self.monthlyPayoutDays = monthlyPayoutDays
            self.weeklyAnchor = weeklyAnchor
            self.weeklyPayoutDays = weeklyPayoutDays
        }
    }
}

extension Stripe.TransferSchedule.WeeklyPayoutDays {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "friday": .friday
            case "monday": .monday
            case "thursday": .thursday
            case "tuesday": .tuesday
            case "wednesday": .wednesday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .friday: "friday"
        case .monday: "monday"
        case .thursday: "thursday"
        case .tuesday: "tuesday"
        case .wednesday: "wednesday"
        case .other(let value): value
        }
    }
}

extension Stripe.TransferSchedule {
    public enum WeeklyPayoutDays: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case friday
        case monday
        case thursday
        case tuesday
        case wednesday
        case other(String)
    }
}
