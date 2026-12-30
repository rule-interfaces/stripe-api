public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerBalanceCustomerBalanceSettings: Hashable, Sendable, JSON.Coded {
        public var reconciliationMode: Stripe.CustomerBalanceCustomerBalanceSettings.ReconciliationMode
        public var usingMerchantDefault: Bool

        public init(reconciliationMode: Stripe.CustomerBalanceCustomerBalanceSettings.ReconciliationMode, usingMerchantDefault: Bool) {
            self.reconciliationMode = reconciliationMode
            self.usingMerchantDefault = usingMerchantDefault
        }
    }
}

extension Stripe.CustomerBalanceCustomerBalanceSettings.ReconciliationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Stripe.CustomerBalanceCustomerBalanceSettings {
    public enum ReconciliationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}
