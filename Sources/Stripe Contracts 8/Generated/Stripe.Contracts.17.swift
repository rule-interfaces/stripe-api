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

extension StripeContracts8.Terminal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectionTokens: ConnectionTokens.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts8.Terminal.ConnectionTokens.Request.CreateHeaders,
                _ request: StripeContracts8.Terminal.ConnectionTokens.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TerminalConnectionToken
        }
    }
}

extension StripeContracts8.Terminal.ConnectionTokens: HTTP.Interface {}

extension StripeContracts8.Terminal.ConnectionTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/connection_tokens"
        HTTP.Header.record(StripeContracts8.Terminal.ConnectionTokens.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.ConnectionTokens.Request.Create.self)
    }
}

extension StripeContracts8.Terminal.ConnectionTokens {
    public enum Request {}
}

extension StripeContracts8.Terminal.ConnectionTokens.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.ConnectionTokens.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var location: String?

        public init(expand: [String]? = nil, location: String? = nil) {
            self.expand = expand
            self.location = location
        }
    }
}

extension StripeContracts8.Terminal.ConnectionTokens.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.ConnectionTokens.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
