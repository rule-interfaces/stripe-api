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
public import Stripe_Types_4

extension StripeContracts2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MeterEventAdjustments: MeterEventAdjustments.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts2.Billing.MeterEventAdjustments.Request.CreateHeaders,
                _ request: StripeContracts2.Billing.MeterEventAdjustments.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.BillingMeterEventAdjustment
        }
    }
}

extension StripeContracts2.Billing.MeterEventAdjustments: HTTP.Interface {}

extension StripeContracts2.Billing.MeterEventAdjustments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/meter_event_adjustments"
        HTTP.Header.record(StripeContracts2.Billing.MeterEventAdjustments.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.MeterEventAdjustments.Request.Create.self)
    }
}

extension StripeContracts2.Billing.MeterEventAdjustments {
    public enum Request {}
}

extension StripeContracts2.Billing.MeterEventAdjustments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.MeterEventAdjustments.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var eventName: String
        public let type: StripeContracts2.Billing.MeterEventAdjustments.Request.Create.TypeValue
        public var cancel: StripeContracts2.Billing.MeterEventAdjustments.Request.Create.Cancel?
        public var expand: [String]?

        public init(eventName: String, cancel: StripeContracts2.Billing.MeterEventAdjustments.Request.Create.Cancel? = nil, expand: [String]? = nil) {
            self.eventName = eventName
            self.cancel = cancel
            self.expand = expand
            self.type = .cancel
        }

        private init(
            eventName: String,
            type: StripeContracts2.Billing.MeterEventAdjustments.Request.Create.TypeValue,
            cancel: StripeContracts2.Billing.MeterEventAdjustments.Request.Create.Cancel?,
            expand: [String]?
        ) {
            self.eventName = eventName
            self.type = type
            self.cancel = cancel
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.MeterEventAdjustments.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.MeterEventAdjustments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.MeterEventAdjustments.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.MeterEventAdjustments.Request.Create {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var identifier: String?

        public init(identifier: String? = nil) {
            self.identifier = identifier
        }
    }
}

extension StripeContracts2.Billing.MeterEventAdjustments.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancel
    }
}
