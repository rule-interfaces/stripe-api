public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types

extension StripeContracts1.V2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MeterEventStream: MeterEventStream.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts1.V2.Billing.MeterEventStream.Request.CreateHeaders,
                _ request: StripeContracts1.V2.Billing.MeterEventStream.Request.Create
            ) async throws(Stripe.Failure) -> JSON
        }
    }
}

extension StripeContracts1.V2.Billing.MeterEventStream: HTTP.Interface {}

extension StripeContracts1.V2.Billing.MeterEventStream.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/billing/meter_event_stream"
        HTTP.Header.record(StripeContracts1.V2.Billing.MeterEventStream.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Billing.MeterEventStream.Request.Create.self)
        HTTP.Target.Origin("https://meter-events.stripe.com")
    }
}

extension StripeContracts1.V2.Billing.MeterEventStream {
    public enum Request {}
}

extension StripeContracts1.V2.Billing.MeterEventStream.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Billing.MeterEventStream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var events: [StripeContracts1.V2.Billing.MeterEventStream.Request.Create.Events]

        public init(events: [StripeContracts1.V2.Billing.MeterEventStream.Request.Create.Events]) {
            self.events = events
        }
    }
}

extension StripeContracts1.V2.Billing.MeterEventStream.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Billing.MeterEventStream.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Billing.MeterEventStream.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var eventName: String
        public var payload: [String: String]
        public var identifier: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(eventName: String, payload: [String: String], identifier: String? = nil, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.eventName = eventName
            self.payload = payload
            self.identifier = identifier
            self.timestamp = timestamp
        }
    }
}
