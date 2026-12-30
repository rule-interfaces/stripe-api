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

extension StripeContracts4.Entitlements {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts4.Entitlements.Features.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.Entitlements.Features.Reply.List
            func create(
                _ headers: StripeContracts4.Entitlements.Features.Request.CreateHeaders,
                _ request: StripeContracts4.Entitlements.Features.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.EntitlementsFeature
            func get(id: String, _ query: StripeContracts4.Entitlements.Features.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.EntitlementsFeature
            func update(
                id: String,
                _ headers: StripeContracts4.Entitlements.Features.Request.UpdateHeaders,
                _ request: StripeContracts4.Entitlements.Features.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.EntitlementsFeature
        }
    }
}

extension StripeContracts4.Entitlements.Features: HTTP.Interface {}

extension StripeContracts4.Entitlements.Features.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/entitlements/features"
        HTTP.Query.form(StripeContracts4.Entitlements.Features.Request.ListQuery.self)
    }
}

extension StripeContracts4.Entitlements.Features.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/entitlements/features"
        HTTP.Header.record(StripeContracts4.Entitlements.Features.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts4.Entitlements.Features.Request.Create.self)
    }
}

extension StripeContracts4.Entitlements.Features.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/entitlements/features"
        \.id
        HTTP.Query.form(StripeContracts4.Entitlements.Features.Request.GetQuery.self)
    }
}

extension StripeContracts4.Entitlements.Features.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/entitlements/features"
        \.id
        HTTP.Header.record(StripeContracts4.Entitlements.Features.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts4.Entitlements.Features.Request.Update.self)
    }
}

extension StripeContracts4.Entitlements.Features {
    public enum Request {}
}

extension StripeContracts4.Entitlements.Features.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var archived: Bool?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var lookupKey: String?
        public var startingAfter: String?

        public init(archived: Bool? = nil, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, lookupKey: String? = nil, startingAfter: String? = nil) {
            self.archived = archived
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.lookupKey = lookupKey
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts4.Entitlements.Features.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Entitlements.Features.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var lookupKey: String
        public var name: String
        public var expand: [String]?
        public var metadata: [String: String]?

        public init(lookupKey: String, name: String, expand: [String]? = nil, metadata: [String: String]? = nil) {
            self.lookupKey = lookupKey
            self.name = name
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts4.Entitlements.Features.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Entitlements.Features.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Entitlements.Features.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var name: String?

        public init(active: Bool? = nil, expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, name: String? = nil) {
            self.active = active
            self.expand = expand
            self.metadata = metadata
            self.name = name
        }
    }
}

extension StripeContracts4.Entitlements.Features {
    public enum Reply {}
}

extension StripeContracts4.Entitlements.Features.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.EntitlementsFeature]
        public var hasMore: Bool
        public let object: StripeContracts4.Entitlements.Features.Reply.List.Object
        public var url: String

        public init(data: [Stripe.EntitlementsFeature], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.EntitlementsFeature], hasMore: Bool, object: StripeContracts4.Entitlements.Features.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.Entitlements.Features.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.Entitlements.Features.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts4.Entitlements.Features.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Entitlements.Features.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Entitlements.Features.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Entitlements.Features.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
