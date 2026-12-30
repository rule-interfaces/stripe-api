import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_5

extension StripeContracts6.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            func list(product: String, _ query: StripeContracts6.Products.Features.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.Products.Features.Reply.List
            func create(
                product: String,
                _ headers: StripeContracts6.Products.Features.Request.CreateHeaders,
                _ request: StripeContracts6.Products.Features.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.ProductFeature
            func get(product: String, id: String, _ query: StripeContracts6.Products.Features.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ProductFeature
            func delete(product: String, id: String) async throws(Stripe.Failure) -> Stripe.DeletedProductFeature
        }
    }
}

extension StripeContracts6.Products.Features: HTTP.Interface {}

extension StripeContracts6.Products.Features.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/products"
        \.product
        "features"
        HTTP.Query.form(StripeContracts6.Products.Features.Request.ListQuery.self)
    }
}

extension StripeContracts6.Products.Features.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/products"
        \.product
        "features"
        HTTP.Header.record(StripeContracts6.Products.Features.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.Products.Features.Request.Create.self)
    }
}

extension StripeContracts6.Products.Features.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/products"
        \.product
        "features"
        \.id
        HTTP.Query.form(StripeContracts6.Products.Features.Request.GetQuery.self)
    }
}

extension StripeContracts6.Products.Features.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/products"
        \.product
        "features"
        \.id
    }
}

extension StripeContracts6.Products.Features {
    public enum Request {}
}

extension StripeContracts6.Products.Features.Request {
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

extension StripeContracts6.Products.Features.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Products.Features.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var entitlementFeature: String
        public var expand: [String]?

        public init(entitlementFeature: String, expand: [String]? = nil) {
            self.entitlementFeature = entitlementFeature
            self.expand = expand
        }
    }
}

extension StripeContracts6.Products.Features.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.Products.Features {
    public enum Reply {}
}

extension StripeContracts6.Products.Features.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.ProductFeature]
        public var hasMore: Bool
        public let object: StripeContracts6.Products.Features.Reply.List.Object
        public var url: String

        public init(data: [Stripe.ProductFeature], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.ProductFeature], hasMore: Bool, object: StripeContracts6.Products.Features.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.Products.Features.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.Products.Features.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.Products.Features.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Products.Features.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
