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
public import Stripe_Types_6

extension StripeContracts9.TestHelpers.Issuing.Cards.Shipping {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deliver: Deliver.Interface, Sendable {
        public protocol Interface {
            func create(
                card: String,
                _ headers: StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver.Request.CreateHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.IssuingCard
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver: HTTP.Interface {}

extension StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/cards"
        \.card
        "shipping/deliver"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver.Request.Create.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver {
    public enum Request {}
}

extension StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Deliver.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
