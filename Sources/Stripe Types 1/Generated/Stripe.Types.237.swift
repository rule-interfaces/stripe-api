public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceSettingsResourceAutomaticTransferRule: Hashable, Sendable, JSON.Coded {
        public var payoutMethod: String
        public var type: Stripe.BalanceSettingsResourceAutomaticTransferRule.TypeValue
        public var transferUpToAmount: Int64?

        public init(payoutMethod: String, type: Stripe.BalanceSettingsResourceAutomaticTransferRule.TypeValue, transferUpToAmount: Int64? = nil) {
            self.payoutMethod = payoutMethod
            self.type = type
            self.transferUpToAmount = transferUpToAmount
        }
    }
}

extension Stripe.BalanceSettingsResourceAutomaticTransferRule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "transfer_all": .transferAll
            case "transfer_up_to_amount": .transferUpToAmount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transferAll: "transfer_all"
        case .transferUpToAmount: "transfer_up_to_amount"
        case .other(let value): value
        }
    }
}

extension Stripe.BalanceSettingsResourceAutomaticTransferRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transferAll
        case transferUpToAmount
        case other(String)
    }
}
