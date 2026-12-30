public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceSettingsResourcePayoutSchedule: Hashable, Sendable, JSON.Coded {
        public var interval: Stripe.BalanceSettingsResourcePayoutSchedule.Interval?
        public var monthlyPayoutDays: [Int64]?
        public var weeklyPayoutDays: [Stripe.BalanceSettingsResourcePayoutSchedule.WeeklyPayoutDays]?

        public init(
            interval: Stripe.BalanceSettingsResourcePayoutSchedule.Interval? = nil,
            monthlyPayoutDays: [Int64]? = nil,
            weeklyPayoutDays: [Stripe.BalanceSettingsResourcePayoutSchedule.WeeklyPayoutDays]? = nil
        ) {
            self.interval = interval
            self.monthlyPayoutDays = monthlyPayoutDays
            self.weeklyPayoutDays = weeklyPayoutDays
        }
    }
}

extension Stripe.BalanceSettingsResourcePayoutSchedule.Interval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "manual": .manual
            case "monthly": .monthly
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .manual: "manual"
        case .monthly: "monthly"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension Stripe.BalanceSettingsResourcePayoutSchedule.WeeklyPayoutDays {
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

extension Stripe.BalanceSettingsResourcePayoutSchedule {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case manual
        case monthly
        case weekly
        case other(String)
    }
}

extension Stripe.BalanceSettingsResourcePayoutSchedule {
    public enum WeeklyPayoutDays: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case friday
        case monday
        case thursday
        case tuesday
        case wednesday
        case other(String)
    }
}
