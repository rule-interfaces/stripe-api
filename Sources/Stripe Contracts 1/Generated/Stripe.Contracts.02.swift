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

extension StripeContracts1.V2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MeterEventSession: MeterEventSession.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: StripeContracts1.V2.Billing.MeterEventSession.Request.CreateHeaders) async throws(Stripe.Failure) -> Stripe.V2BillingMeterEventSession
        }
    }
}

extension StripeContracts1.V2.Billing.MeterEventSession: HTTP.Interface {}

extension StripeContracts1.V2.Billing.MeterEventSession.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/billing/meter_event_session"
        HTTP.Header.record(StripeContracts1.V2.Billing.MeterEventSession.Request.CreateHeaders.self)
    }
}

extension StripeContracts1.V2.Billing.MeterEventSession {
    public enum Request {}
}

extension StripeContracts1.V2.Billing.MeterEventSession.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Billing.MeterEventSession.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Billing.MeterEventSession.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
