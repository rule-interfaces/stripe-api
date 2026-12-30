public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceSettingsResourcePayouts: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.BalanceSettingsResourcePayouts.Status
        public var automaticTransferRulesByCurrency: [String: [Stripe.BalanceSettingsResourceAutomaticTransferRule]]?
        public var minimumBalanceByCurrency: [String: Int64]?
        public var schedule: Stripe.BalanceSettingsResourcePayoutSchedule?
        public var statementDescriptor: String?

        public init(
            status: Stripe.BalanceSettingsResourcePayouts.Status,
            automaticTransferRulesByCurrency: [String: [Stripe.BalanceSettingsResourceAutomaticTransferRule]]? = nil,
            minimumBalanceByCurrency: [String: Int64]? = nil,
            schedule: Stripe.BalanceSettingsResourcePayoutSchedule? = nil,
            statementDescriptor: String? = nil
        ) {
            self.status = status
            self.automaticTransferRulesByCurrency = automaticTransferRulesByCurrency
            self.minimumBalanceByCurrency = minimumBalanceByCurrency
            self.schedule = schedule
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension Stripe.BalanceSettingsResourcePayouts.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension Stripe.BalanceSettingsResourcePayouts {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
