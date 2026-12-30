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
public import Stripe_Types_1

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EphemeralKeys: EphemeralKeys.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: StripeContracts4.EphemeralKeys.Request.CreateHeaders, _ request: StripeContracts4.EphemeralKeys.Request.Create) async throws(Stripe.Failure) -> Stripe.EphemeralKey
            func delete(key: String, _ request: StripeContracts4.EphemeralKeys.Request.Delete) async throws(Stripe.Failure) -> Stripe.EphemeralKey
        }
    }
}

extension StripeContracts4.EphemeralKeys: HTTP.Interface {}

extension StripeContracts4.EphemeralKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ephemeral_keys"
        HTTP.Header.record(StripeContracts4.EphemeralKeys.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts4.EphemeralKeys.Request.Create.self)
    }
}

extension StripeContracts4.EphemeralKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/ephemeral_keys"
        \.key
        HTTP.Body.form(StripeContracts4.EphemeralKeys.Request.Delete.self)
    }
}

extension StripeContracts4.EphemeralKeys {
    public enum Request {}
}

extension StripeContracts4.EphemeralKeys.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.EphemeralKeys.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var customer: String?
        public var expand: [String]?
        public var issuingCard: String?
        public var nonce: String?
        public var verificationSession: String?

        public init(customer: String? = nil, expand: [String]? = nil, issuingCard: String? = nil, nonce: String? = nil, verificationSession: String? = nil) {
            self.customer = customer
            self.expand = expand
            self.issuingCard = issuingCard
            self.nonce = nonce
            self.verificationSession = verificationSession
        }
    }
}

extension StripeContracts4.EphemeralKeys.Request {
    @Form(keys: .snake)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.EphemeralKeys.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.EphemeralKeys.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
