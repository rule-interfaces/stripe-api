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
public import Stripe_Types_4

extension StripeContracts2.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var delete: StripeContracts2.Apps.Secrets.Delete { get }
            var find: StripeContracts2.Apps.Secrets.Find { get }
            func list(_ query: StripeContracts2.Apps.Secrets.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.Apps.Secrets.Reply.List
            func create(_ headers: StripeContracts2.Apps.Secrets.Request.CreateHeaders, _ request: StripeContracts2.Apps.Secrets.Request.Create) async throws(Stripe.Failure) -> Stripe.AppsSecret
        }
    }
}

extension StripeContracts2.Apps.Secrets: HTTP.Interface {}

extension StripeContracts2.Apps.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/apps/secrets"
        HTTP.Query.form(StripeContracts2.Apps.Secrets.Request.ListQuery.self)
    }
}

extension StripeContracts2.Apps.Secrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/apps/secrets"
        HTTP.Header.record(StripeContracts2.Apps.Secrets.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.Apps.Secrets.Request.Create.self)
    }
}

extension StripeContracts2.Apps.Secrets {
    public enum Request {}
}

extension StripeContracts2.Apps.Secrets.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var scope: StripeContracts2.Apps.Secrets.Request.ListQuery.Scope
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(scope: StripeContracts2.Apps.Secrets.Request.ListQuery.Scope, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.scope = scope
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts2.Apps.Secrets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Apps.Secrets.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var name: String
        public var payload: String
        public var scope: StripeContracts2.Apps.Secrets.Request.Create.Scope
        public var expand: [String]?
        public var expiresAt: Int64?

        public init(name: String, payload: String, scope: StripeContracts2.Apps.Secrets.Request.Create.Scope, expand: [String]? = nil, expiresAt: Int64? = nil) {
            self.name = name
            self.payload = payload
            self.scope = scope
            self.expand = expand
            self.expiresAt = expiresAt
        }
    }
}

extension StripeContracts2.Apps.Secrets {
    public enum Reply {}
}

extension StripeContracts2.Apps.Secrets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.AppsSecret]
        public var hasMore: Bool
        public let object: StripeContracts2.Apps.Secrets.Reply.List.Object
        public var url: String

        public init(data: [Stripe.AppsSecret], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.AppsSecret], hasMore: Bool, object: StripeContracts2.Apps.Secrets.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.Apps.Secrets.Request.ListQuery.Scope.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Apps.Secrets.Request.ListQuery.Scope {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case user
    }
}

extension StripeContracts2.Apps.Secrets.Request.ListQuery {
    @Form(keys: .snake)
    public struct Scope: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts2.Apps.Secrets.Request.ListQuery.Scope.TypeValue
        public var user: String?

        public init(type: StripeContracts2.Apps.Secrets.Request.ListQuery.Scope.TypeValue, user: String? = nil) {
            self.type = type
            self.user = user
        }
    }
}

extension StripeContracts2.Apps.Secrets.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.Apps.Secrets.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts2.Apps.Secrets.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Apps.Secrets.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Apps.Secrets.Request.Create.Scope.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Apps.Secrets.Request.Create.Scope {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case user
    }
}

extension StripeContracts2.Apps.Secrets.Request.Create {
    @Form(keys: .snake)
    public struct Scope: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts2.Apps.Secrets.Request.Create.Scope.TypeValue
        public var user: String?

        public init(type: StripeContracts2.Apps.Secrets.Request.Create.Scope.TypeValue, user: String? = nil) {
            self.type = type
            self.user = user
        }
    }
}
