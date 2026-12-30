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

extension StripeContracts3.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CashBalanceTransactions: CashBalanceTransactions.Interface, Sendable {
        public protocol Interface {
            func list(
                customer: String,
                _ query: StripeContracts3.Customers.CashBalanceTransactions.Request.ListQuery
            ) async throws(Stripe.Failure) -> StripeContracts3.Customers.CashBalanceTransactions.Reply.List
            func get(
                customer: String,
                transaction: String,
                _ query: StripeContracts3.Customers.CashBalanceTransactions.Request.GetQuery
            ) async throws(Stripe.Failure) -> Stripe.CustomerCashBalanceTransaction
        }
    }
}

extension StripeContracts3.Customers.CashBalanceTransactions: HTTP.Interface {}

extension StripeContracts3.Customers.CashBalanceTransactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "cash_balance_transactions"
        HTTP.Query.form(StripeContracts3.Customers.CashBalanceTransactions.Request.ListQuery.self)
    }
}

extension StripeContracts3.Customers.CashBalanceTransactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "cash_balance_transactions"
        \.transaction
        HTTP.Query.form(StripeContracts3.Customers.CashBalanceTransactions.Request.GetQuery.self)
    }
}

extension StripeContracts3.Customers.CashBalanceTransactions {
    public enum Request {}
}

extension StripeContracts3.Customers.CashBalanceTransactions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts3.Customers.CashBalanceTransactions.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Customers.CashBalanceTransactions {
    public enum Reply {}
}

extension StripeContracts3.Customers.CashBalanceTransactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.CustomerCashBalanceTransaction]
        public var hasMore: Bool
        public let object: StripeContracts3.Customers.CashBalanceTransactions.Reply.List.Object
        public var url: String

        public init(data: [Stripe.CustomerCashBalanceTransaction], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.CustomerCashBalanceTransaction], hasMore: Bool, object: StripeContracts3.Customers.CashBalanceTransactions.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.Customers.CashBalanceTransactions.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.CashBalanceTransactions.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
