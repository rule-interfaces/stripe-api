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
import JSON
public import Stripe_Types
public import Stripe_Types_4

extension StripeContracts2.Apps.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts2.Apps.Secrets.Delete.Request.CreateHeaders,
                _ request: StripeContracts2.Apps.Secrets.Delete.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.AppsSecret
        }
    }
}

extension StripeContracts2.Apps.Secrets.Delete: HTTP.Interface {}

extension StripeContracts2.Apps.Secrets.Delete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/apps/secrets/delete"
        HTTP.Header.record(StripeContracts2.Apps.Secrets.Delete.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.Apps.Secrets.Delete.Request.Create.self)
    }
}

extension StripeContracts2.Apps.Secrets.Delete {
    public enum Request {}
}

extension StripeContracts2.Apps.Secrets.Delete.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Apps.Secrets.Delete.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var name: String
        public var scope: StripeContracts2.Apps.Secrets.Delete.Request.Create.Scope
        public var expand: [String]?

        public init(name: String, scope: StripeContracts2.Apps.Secrets.Delete.Request.Create.Scope, expand: [String]? = nil) {
            self.name = name
            self.scope = scope
            self.expand = expand
        }
    }
}

extension StripeContracts2.Apps.Secrets.Delete.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Apps.Secrets.Delete.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Apps.Secrets.Delete.Request.Create.Scope.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Apps.Secrets.Delete.Request.Create.Scope {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case user
    }
}

extension StripeContracts2.Apps.Secrets.Delete.Request.Create {
    @Form(keys: .snake)
    public struct Scope: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts2.Apps.Secrets.Delete.Request.Create.Scope.TypeValue
        public var user: String?

        public init(type: StripeContracts2.Apps.Secrets.Delete.Request.Create.Scope.TypeValue, user: String? = nil) {
            self.type = type
            self.user = user
        }
    }
}
