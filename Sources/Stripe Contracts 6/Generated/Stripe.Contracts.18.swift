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

extension StripeContracts6.Quotes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ComputedUpfrontLineItems: ComputedUpfrontLineItems.Interface, Sendable {
        public protocol Interface {
            func list(
                quote: String,
                _ query: StripeContracts6.Quotes.ComputedUpfrontLineItems.Request.ListQuery
            ) async throws(Stripe.Failure) -> StripeContracts6.Quotes.ComputedUpfrontLineItems.Reply.List
        }
    }
}

extension StripeContracts6.Quotes.ComputedUpfrontLineItems: HTTP.Interface {}

extension StripeContracts6.Quotes.ComputedUpfrontLineItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/quotes"
        \.quote
        "computed_upfront_line_items"
        HTTP.Query.form(StripeContracts6.Quotes.ComputedUpfrontLineItems.Request.ListQuery.self)
    }
}

extension StripeContracts6.Quotes.ComputedUpfrontLineItems {
    public enum Request {}
}

extension StripeContracts6.Quotes.ComputedUpfrontLineItems.Request {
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

extension StripeContracts6.Quotes.ComputedUpfrontLineItems {
    public enum Reply {}
}

extension StripeContracts6.Quotes.ComputedUpfrontLineItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Item]
        public var hasMore: Bool
        public let object: StripeContracts6.Quotes.ComputedUpfrontLineItems.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Item], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Item], hasMore: Bool, object: StripeContracts6.Quotes.ComputedUpfrontLineItems.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.Quotes.ComputedUpfrontLineItems.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.Quotes.ComputedUpfrontLineItems.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
