public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceSettingsResourcePayments: Hashable, Sendable, JSON.Coded {
        public var defaultSettlementCurrency: String
        public var settlementTiming: Stripe.BalanceSettingsResourceSettlementTiming
        public var debitNegativeBalances: Bool?
        public var payouts: Stripe.BalanceSettingsResourcePayouts?
        public var settlementCurrencies: [String: Stripe.BalanceSettingsResourcePayments.SettlementCurrencies]?

        public init(
            defaultSettlementCurrency: String,
            settlementTiming: Stripe.BalanceSettingsResourceSettlementTiming,
            debitNegativeBalances: Bool? = nil,
            payouts: Stripe.BalanceSettingsResourcePayouts? = nil,
            settlementCurrencies: [String: Stripe.BalanceSettingsResourcePayments.SettlementCurrencies]? = nil
        ) {
            self.defaultSettlementCurrency = defaultSettlementCurrency
            self.settlementTiming = settlementTiming
            self.debitNegativeBalances = debitNegativeBalances
            self.payouts = payouts
            self.settlementCurrencies = settlementCurrencies
        }
    }
}

extension Stripe.BalanceSettingsResourcePayments.SettlementCurrencies {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "restricted_by_application": .restrictedByApplication
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .restrictedByApplication: "restricted_by_application"
        case .other(let value): value
        }
    }
}

extension Stripe.BalanceSettingsResourcePayments {
    public enum SettlementCurrencies: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case restrictedByApplication
        case other(String)
    }
}
