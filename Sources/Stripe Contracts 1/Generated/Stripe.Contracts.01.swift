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
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_2

extension StripeContracts1.V2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MeterEventAdjustments: MeterEventAdjustments.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts1.V2.Billing.MeterEventAdjustments.Request.CreateHeaders,
                _ request: StripeContracts1.V2.Billing.MeterEventAdjustments.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2BillingMeterEventAdjustment
        }
    }
}

extension StripeContracts1.V2.Billing.MeterEventAdjustments: HTTP.Interface {}

extension StripeContracts1.V2.Billing.MeterEventAdjustments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/billing/meter_event_adjustments"
        HTTP.Header.record(StripeContracts1.V2.Billing.MeterEventAdjustments.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Billing.MeterEventAdjustments.Request.Create.self)
    }
}

extension StripeContracts1.V2.Billing.MeterEventAdjustments {
    public enum Request {}
}

extension StripeContracts1.V2.Billing.MeterEventAdjustments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Billing.MeterEventAdjustments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cancel: StripeContracts1.V2.Billing.MeterEventAdjustments.Request.Create.Cancel
        public var eventName: String
        public let type: StripeContracts1.V2.Billing.MeterEventAdjustments.Request.Create.TypeValue

        public init(cancel: StripeContracts1.V2.Billing.MeterEventAdjustments.Request.Create.Cancel, eventName: String) {
            self.cancel = cancel
            self.eventName = eventName
            self.type = .cancel
        }

        private init(
            cancel: StripeContracts1.V2.Billing.MeterEventAdjustments.Request.Create.Cancel,
            eventName: String,
            type: StripeContracts1.V2.Billing.MeterEventAdjustments.Request.Create.TypeValue
        ) {
            self.cancel = cancel
            self.eventName = eventName
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Billing.MeterEventAdjustments.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Billing.MeterEventAdjustments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Billing.MeterEventAdjustments.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Billing.MeterEventAdjustments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var identifier: String

        public init(identifier: String) {
            self.identifier = identifier
        }
    }
}

extension StripeContracts1.V2.Billing.MeterEventAdjustments.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancel
    }
}
