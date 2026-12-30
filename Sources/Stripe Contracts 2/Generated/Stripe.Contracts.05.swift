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
public import Stripe_Types_7

extension StripeContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Capabilities: Capabilities.Interface, Sendable {
        public protocol Interface {
            func list(account: String, _ query: StripeContracts2.Accounts.Capabilities.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.Accounts.Capabilities.Reply.List
            func get(account: String, capability: String, _ query: StripeContracts2.Accounts.Capabilities.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Capability
            func update(
                account: String,
                capability: String,
                _ headers: StripeContracts2.Accounts.Capabilities.Request.UpdateHeaders,
                _ request: StripeContracts2.Accounts.Capabilities.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.Capability
        }
    }
}

extension StripeContracts2.Accounts.Capabilities: HTTP.Interface {}

extension StripeContracts2.Accounts.Capabilities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/accounts"
        \.account
        "capabilities"
        HTTP.Query.form(StripeContracts2.Accounts.Capabilities.Request.ListQuery.self)
    }
}

extension StripeContracts2.Accounts.Capabilities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/accounts"
        \.account
        "capabilities"
        \.capability
        HTTP.Query.form(StripeContracts2.Accounts.Capabilities.Request.GetQuery.self)
    }
}

extension StripeContracts2.Accounts.Capabilities.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/accounts"
        \.account
        "capabilities"
        \.capability
        HTTP.Header.record(StripeContracts2.Accounts.Capabilities.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts2.Accounts.Capabilities.Request.Update.self)
    }
}

extension StripeContracts2.Accounts.Capabilities {
    public enum Request {}
}

extension StripeContracts2.Accounts.Capabilities.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Accounts.Capabilities.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Accounts.Capabilities.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Capabilities.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var requested: Bool?

        public init(expand: [String]? = nil, requested: Bool? = nil) {
            self.expand = expand
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Capabilities {
    public enum Reply {}
}

extension StripeContracts2.Accounts.Capabilities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Capability]
        public var hasMore: Bool
        public let object: StripeContracts2.Accounts.Capabilities.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Capability], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Capability], hasMore: Bool, object: StripeContracts2.Accounts.Capabilities.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.Accounts.Capabilities.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Capabilities.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts2.Accounts.Capabilities.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Accounts.Capabilities.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
