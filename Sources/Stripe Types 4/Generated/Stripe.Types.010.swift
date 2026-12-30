public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashBalance: Hashable, Sendable, JSON.Coded {
        public var customer: String
        public var livemode: Bool
        public let object: Stripe.CashBalance.Object
        public var settings: Stripe.CustomerBalanceCustomerBalanceSettings
        public var available: [String: Int64]?
        public var customerAccount: String?

        public init(customer: String, livemode: Bool, settings: Stripe.CustomerBalanceCustomerBalanceSettings, available: [String: Int64]? = nil, customerAccount: String? = nil) {
            self.customer = customer
            self.livemode = livemode
            self.settings = settings
            self.available = available
            self.customerAccount = customerAccount
            self.object = .cashBalance
        }

        private init(
            customer: String,
            livemode: Bool,
            object: Stripe.CashBalance.Object,
            settings: Stripe.CustomerBalanceCustomerBalanceSettings,
            available: [String: Int64]?,
            customerAccount: String?
        ) {
            self.customer = customer
            self.livemode = livemode
            self.object = object
            self.settings = settings
            self.available = available
            self.customerAccount = customerAccount
        }
    }
}

extension Stripe.CashBalance.Object {
    public var description: String { rawValue }
}

extension Stripe.CashBalance {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cashBalance = "cash_balance"
    }
}
