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

extension StripeContracts2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MeterEvents: MeterEvents.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts2.Billing.MeterEvents.Request.CreateHeaders,
                _ request: StripeContracts2.Billing.MeterEvents.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.BillingMeterEvent
        }
    }
}

extension StripeContracts2.Billing.MeterEvents: HTTP.Interface {}

extension StripeContracts2.Billing.MeterEvents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/meter_events"
        HTTP.Header.record(StripeContracts2.Billing.MeterEvents.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.MeterEvents.Request.Create.self)
    }
}

extension StripeContracts2.Billing.MeterEvents {
    public enum Request {}
}

extension StripeContracts2.Billing.MeterEvents.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.MeterEvents.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var eventName: String
        public var payload: [String: String]
        public var expand: [String]?
        public var identifier: String?
        public var timestamp: Int64?

        public init(eventName: String, payload: [String: String], expand: [String]? = nil, identifier: String? = nil, timestamp: Int64? = nil) {
            self.eventName = eventName
            self.payload = payload
            self.expand = expand
            self.identifier = identifier
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts2.Billing.MeterEvents.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.MeterEvents.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
