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
public import Stripe_Types_1

extension StripeContracts4.FinancialConnections.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Owners: Owners.Interface, Sendable {
        public protocol Interface {
            func list(
                account: String,
                _ query: StripeContracts4.FinancialConnections.Accounts.Owners.Request.ListQuery
            ) async throws(Stripe.Failure) -> StripeContracts4.FinancialConnections.Accounts.Owners.Reply.List
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Owners: HTTP.Interface {}

extension StripeContracts4.FinancialConnections.Accounts.Owners.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_connections/accounts"
        \.account
        "owners"
        HTTP.Query.form(StripeContracts4.FinancialConnections.Accounts.Owners.Request.ListQuery.self)
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Owners {
    public enum Request {}
}

extension StripeContracts4.FinancialConnections.Accounts.Owners.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ownership: String
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(ownership: String, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.ownership = ownership
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Owners {
    public enum Reply {}
}

extension StripeContracts4.FinancialConnections.Accounts.Owners.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.FinancialConnectionsAccountOwner]
        public var hasMore: Bool
        public let object: StripeContracts4.FinancialConnections.Accounts.Owners.Reply.List.Object
        public var url: String

        public init(data: [Stripe.FinancialConnectionsAccountOwner], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.FinancialConnectionsAccountOwner], hasMore: Bool, object: StripeContracts4.FinancialConnections.Accounts.Owners.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Owners.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.FinancialConnections.Accounts.Owners.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
