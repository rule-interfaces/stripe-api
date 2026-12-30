public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceBalance: Hashable, Sendable, JSON.Coded {
        public var asOf: Int64
        public var current: [String: Int64]
        public var type: Stripe.BankConnectionsResourceBalance.TypeValue
        public var cash: Stripe.BankConnectionsResourceBalanceApiResourceCashBalance?
        public var credit: Stripe.BankConnectionsResourceBalanceApiResourceCreditBalance?

        public init(
            asOf: Int64,
            current: [String: Int64],
            type: Stripe.BankConnectionsResourceBalance.TypeValue,
            cash: Stripe.BankConnectionsResourceBalanceApiResourceCashBalance? = nil,
            credit: Stripe.BankConnectionsResourceBalanceApiResourceCreditBalance? = nil
        ) {
            self.asOf = asOf
            self.current = current
            self.type = type
            self.cash = cash
            self.credit = credit
        }
    }
}

extension Stripe.BankConnectionsResourceBalance.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cash": .cash
            case "credit": .credit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cash: "cash"
        case .credit: "credit"
        case .other(let value): value
        }
    }
}

extension Stripe.BankConnectionsResourceBalance {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cash
        case credit
        case other(String)
    }
}
