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
public import Stripe_Types_2

extension StripeContracts7.Sigma {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SavedQueries: SavedQueries.Interface, Sendable {
        public protocol Interface {
            func update(
                id: String,
                _ headers: StripeContracts7.Sigma.SavedQueries.Request.UpdateHeaders,
                _ request: StripeContracts7.Sigma.SavedQueries.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.SigmaSigmaApiQuery
        }
    }
}

extension StripeContracts7.Sigma.SavedQueries: HTTP.Interface {}

extension StripeContracts7.Sigma.SavedQueries.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sigma/saved_queries"
        \.id
        HTTP.Header.record(StripeContracts7.Sigma.SavedQueries.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts7.Sigma.SavedQueries.Request.Update.self)
    }
}

extension StripeContracts7.Sigma.SavedQueries {
    public enum Request {}
}

extension StripeContracts7.Sigma.SavedQueries.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Sigma.SavedQueries.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var name: String?
        public var sql: String?

        public init(expand: [String]? = nil, name: String? = nil, sql: String? = nil) {
            self.expand = expand
            self.name = name
            self.sql = sql
        }
    }
}

extension StripeContracts7.Sigma.SavedQueries.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Sigma.SavedQueries.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
