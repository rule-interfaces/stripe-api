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

extension StripeContracts5.PaymentIntents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts5.PaymentIntents.Search.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts5.PaymentIntents.Search.Reply.List
        }
    }
}

extension StripeContracts5.PaymentIntents.Search: HTTP.Interface {}

extension StripeContracts5.PaymentIntents.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_intents/search"
        HTTP.Query.form(StripeContracts5.PaymentIntents.Search.Request.ListQuery.self)
    }
}

extension StripeContracts5.PaymentIntents.Search {
    public enum Request {}
}

extension StripeContracts5.PaymentIntents.Search.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var expand: [String]?
        public var limit: Int64?
        public var page: String?

        public init(query: String, expand: [String]? = nil, limit: Int64? = nil, page: String? = nil) {
            self.query = query
            self.expand = expand
            self.limit = limit
            self.page = page
        }
    }
}

extension StripeContracts5.PaymentIntents.Search {
    public enum Reply {}
}

extension StripeContracts5.PaymentIntents.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PaymentIntent]
        public var hasMore: Bool
        public let object: StripeContracts5.PaymentIntents.Search.Reply.List.Object
        public var url: String
        public var nextPage: String?
        public var totalCount: Int64?

        public init(data: [Stripe.PaymentIntent], hasMore: Bool, url: String, nextPage: String? = nil, totalCount: Int64? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.nextPage = nextPage
            self.totalCount = totalCount
            self.object = .searchResult
        }

        private init(data: [Stripe.PaymentIntent], hasMore: Bool, object: StripeContracts5.PaymentIntents.Search.Reply.List.Object, url: String, nextPage: String?, totalCount: Int64?) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
            self.nextPage = nextPage
            self.totalCount = totalCount
        }
    }
}

extension StripeContracts5.PaymentIntents.Search.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.Search.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case searchResult = "search_result"
    }
}
