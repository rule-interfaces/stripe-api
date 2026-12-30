public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreditBalanceTransactions: CreditBalanceTransactions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts2.Billing.CreditBalanceTransactions.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.Billing.CreditBalanceTransactions.Reply.List
            func get(id: String, _ query: StripeContracts2.Billing.CreditBalanceTransactions.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.BillingCreditBalanceTransaction
        }
    }
}

extension StripeContracts2.Billing.CreditBalanceTransactions: HTTP.Interface {}

extension StripeContracts2.Billing.CreditBalanceTransactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/credit_balance_transactions"
        HTTP.Query.form(StripeContracts2.Billing.CreditBalanceTransactions.Request.ListQuery.self)
    }
}

extension StripeContracts2.Billing.CreditBalanceTransactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/credit_balance_transactions"
        \.id
        HTTP.Query.form(StripeContracts2.Billing.CreditBalanceTransactions.Request.GetQuery.self)
    }
}

extension StripeContracts2.Billing.CreditBalanceTransactions {
    public enum Request {}
}

extension StripeContracts2.Billing.CreditBalanceTransactions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var creditGrant: String?
        public var customer: String?
        public var customerAccount: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            creditGrant: String? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.creditGrant = creditGrant
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts2.Billing.CreditBalanceTransactions.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.CreditBalanceTransactions {
    public enum Reply {}
}

extension StripeContracts2.Billing.CreditBalanceTransactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.BillingCreditBalanceTransaction]
        public var hasMore: Bool
        public let object: StripeContracts2.Billing.CreditBalanceTransactions.Reply.List.Object
        public var url: String

        public init(data: [Stripe.BillingCreditBalanceTransaction], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.BillingCreditBalanceTransaction], hasMore: Bool, object: StripeContracts2.Billing.CreditBalanceTransactions.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.Billing.CreditBalanceTransactions.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.CreditBalanceTransactions.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
