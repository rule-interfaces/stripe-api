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
public import Stripe_Types_5

extension StripeContracts8.Tax.Transactions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LineItems: LineItems.Interface, Sendable {
        public protocol Interface {
            func list(
                transaction: String,
                _ query: StripeContracts8.Tax.Transactions.LineItems.Request.ListQuery
            ) async throws(Stripe.Failure) -> StripeContracts8.Tax.Transactions.LineItems.Reply.List
        }
    }
}

extension StripeContracts8.Tax.Transactions.LineItems: HTTP.Interface {}

extension StripeContracts8.Tax.Transactions.LineItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax/transactions"
        \.transaction
        "line_items"
        HTTP.Query.form(StripeContracts8.Tax.Transactions.LineItems.Request.ListQuery.self)
    }
}

extension StripeContracts8.Tax.Transactions.LineItems {
    public enum Request {}
}

extension StripeContracts8.Tax.Transactions.LineItems.Request {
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

extension StripeContracts8.Tax.Transactions.LineItems {
    public enum Reply {}
}

extension StripeContracts8.Tax.Transactions.LineItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TaxTransactionLineItem]
        public var hasMore: Bool
        public let object: StripeContracts8.Tax.Transactions.LineItems.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TaxTransactionLineItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TaxTransactionLineItem], hasMore: Bool, object: StripeContracts8.Tax.Transactions.LineItems.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts8.Tax.Transactions.LineItems.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Transactions.LineItems.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
