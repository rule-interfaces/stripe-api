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

extension StripeContracts5.Issuing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settlements: Settlements.Interface, Sendable {
        public protocol Interface {
            func get(settlement: String, _ query: StripeContracts5.Issuing.Settlements.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.IssuingSettlement
            func update(
                settlement: String,
                _ headers: StripeContracts5.Issuing.Settlements.Request.UpdateHeaders,
                _ request: StripeContracts5.Issuing.Settlements.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.IssuingSettlement
        }
    }
}

extension StripeContracts5.Issuing.Settlements: HTTP.Interface {}

extension StripeContracts5.Issuing.Settlements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/issuing/settlements"
        \.settlement
        HTTP.Query.form(StripeContracts5.Issuing.Settlements.Request.GetQuery.self)
    }
}

extension StripeContracts5.Issuing.Settlements.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/issuing/settlements"
        \.settlement
        HTTP.Header.record(StripeContracts5.Issuing.Settlements.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts5.Issuing.Settlements.Request.Update.self)
    }
}

extension StripeContracts5.Issuing.Settlements {
    public enum Request {}
}

extension StripeContracts5.Issuing.Settlements.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts5.Issuing.Settlements.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.Settlements.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var metadata: [String: String]?

        public init(expand: [String]? = nil, metadata: [String: String]? = nil) {
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts5.Issuing.Settlements.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.Issuing.Settlements.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
