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
public import Stripe_Types_7

extension StripeContracts3.Charges.Dispute {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Close: Close.Interface, Sendable {
        public protocol Interface {
            func create(
                charge: String,
                _ headers: StripeContracts3.Charges.Dispute.Close.Request.CreateHeaders,
                _ request: StripeContracts3.Charges.Dispute.Close.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.Dispute
        }
    }
}

extension StripeContracts3.Charges.Dispute.Close: HTTP.Interface {}

extension StripeContracts3.Charges.Dispute.Close.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/charges"
        \.charge
        "dispute/close"
        HTTP.Header.record(StripeContracts3.Charges.Dispute.Close.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.Charges.Dispute.Close.Request.Create.self)
    }
}

extension StripeContracts3.Charges.Dispute.Close {
    public enum Request {}
}

extension StripeContracts3.Charges.Dispute.Close.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Dispute.Close.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Charges.Dispute.Close.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Charges.Dispute.Close.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
