public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingCreditBalanceSummary: Hashable, Sendable, JSON.Coded {
        public var balances: [Stripe.CreditBalance]
        public var customer: Stripe.BillingCreditBalanceSummary.Customer
        public var livemode: Bool
        public let object: Stripe.BillingCreditBalanceSummary.Object
        public var customerAccount: String?

        public init(balances: [Stripe.CreditBalance], customer: Stripe.BillingCreditBalanceSummary.Customer, livemode: Bool, customerAccount: String? = nil) {
            self.balances = balances
            self.customer = customer
            self.livemode = livemode
            self.customerAccount = customerAccount
            self.object = .billingCreditBalanceSummary
        }

        private init(
            balances: [Stripe.CreditBalance],
            customer: Stripe.BillingCreditBalanceSummary.Customer,
            livemode: Bool,
            object: Stripe.BillingCreditBalanceSummary.Object,
            customerAccount: String?
        ) {
            self.balances = balances
            self.customer = customer
            self.livemode = livemode
            self.object = object
            self.customerAccount = customerAccount
        }
    }
}

extension Stripe.BillingCreditBalanceSummary.Customer {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("customer") { return .deletedCustomer(try Stripe.DeletedCustomer.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("customer") { return .customer(try Stripe.Customer.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .customer(let value): try Stripe.Customer.coder.json(value)
                case .deletedCustomer(let value): try Stripe.DeletedCustomer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.BillingCreditBalanceSummary.Object {
    public var description: String { rawValue }
}

extension Stripe.BillingCreditBalanceSummary {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.BillingCreditBalanceSummary {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingCreditBalanceSummary = "billing.credit_balance_summary"
    }
}
