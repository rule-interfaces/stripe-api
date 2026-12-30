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
public import Stripe_Types_4

extension StripeContracts2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Meters: Meters.Interface, Sendable {
        public protocol Interface {
            var eventSummaries: StripeContracts2.Billing.Meters.EventSummaries { get }
            func list(_ query: StripeContracts2.Billing.Meters.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.Billing.Meters.Reply.List
            func create(_ headers: StripeContracts2.Billing.Meters.Request.CreateHeaders, _ request: StripeContracts2.Billing.Meters.Request.Create) async throws(Stripe.Failure) -> Stripe.BillingMeter
            func get(id: String, _ query: StripeContracts2.Billing.Meters.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.BillingMeter
            func update(
                id: String,
                _ headers: StripeContracts2.Billing.Meters.Request.UpdateHeaders,
                _ request: StripeContracts2.Billing.Meters.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.BillingMeter
            func deactivate(
                id: String,
                _ headers: StripeContracts2.Billing.Meters.Request.DeactivateHeaders,
                _ request: StripeContracts2.Billing.Meters.Request.Deactivate
            ) async throws(Stripe.Failure) -> Stripe.BillingMeter
            func reactivate(
                id: String,
                _ headers: StripeContracts2.Billing.Meters.Request.ReactivateHeaders,
                _ request: StripeContracts2.Billing.Meters.Request.Reactivate
            ) async throws(Stripe.Failure) -> Stripe.BillingMeter
        }
    }
}

extension StripeContracts2.Billing.Meters: HTTP.Interface {}

extension StripeContracts2.Billing.Meters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/meters"
        HTTP.Query.form(StripeContracts2.Billing.Meters.Request.ListQuery.self)
    }
}

extension StripeContracts2.Billing.Meters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/meters"
        HTTP.Header.record(StripeContracts2.Billing.Meters.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.Meters.Request.Create.self)
    }
}

extension StripeContracts2.Billing.Meters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/meters"
        \.id
        HTTP.Query.form(StripeContracts2.Billing.Meters.Request.GetQuery.self)
    }
}

extension StripeContracts2.Billing.Meters.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/meters"
        \.id
        HTTP.Header.record(StripeContracts2.Billing.Meters.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.Meters.Request.Update.self)
    }
}

extension StripeContracts2.Billing.Meters.Deactivate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/meters"
        \.id
        "deactivate"
        HTTP.Header.record(StripeContracts2.Billing.Meters.Request.DeactivateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.Meters.Request.Deactivate.self)
    }
}

extension StripeContracts2.Billing.Meters.Reactivate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/meters"
        \.id
        "reactivate"
        HTTP.Header.record(StripeContracts2.Billing.Meters.Request.ReactivateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.Meters.Request.Reactivate.self)
    }
}

extension StripeContracts2.Billing.Meters {
    public enum Request {}
}

extension StripeContracts2.Billing.Meters.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts2.Billing.Meters.Request.ListQuery.Status?

        public init(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil, status: StripeContracts2.Billing.Meters.Request.ListQuery.Status? = nil) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts2.Billing.Meters.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Meters.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var defaultAggregation: StripeContracts2.Billing.Meters.Request.Create.DefaultAggregation
        public var displayName: String
        public var eventName: String
        public var customerMapping: StripeContracts2.Billing.Meters.Request.Create.CustomerMapping?
        public var eventTimeWindow: StripeContracts2.Billing.Meters.Request.Create.EventTimeWindow?
        public var expand: [String]?
        public var valueSettings: StripeContracts2.Billing.Meters.Request.Create.ValueSettings?

        public init(
            defaultAggregation: StripeContracts2.Billing.Meters.Request.Create.DefaultAggregation,
            displayName: String,
            eventName: String,
            customerMapping: StripeContracts2.Billing.Meters.Request.Create.CustomerMapping? = nil,
            eventTimeWindow: StripeContracts2.Billing.Meters.Request.Create.EventTimeWindow? = nil,
            expand: [String]? = nil,
            valueSettings: StripeContracts2.Billing.Meters.Request.Create.ValueSettings? = nil
        ) {
            self.defaultAggregation = defaultAggregation
            self.displayName = displayName
            self.eventName = eventName
            self.customerMapping = customerMapping
            self.eventTimeWindow = eventTimeWindow
            self.expand = expand
            self.valueSettings = valueSettings
        }
    }
}

extension StripeContracts2.Billing.Meters.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.Meters.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Meters.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var displayName: String?
        public var expand: [String]?

        public init(displayName: String? = nil, expand: [String]? = nil) {
            self.displayName = displayName
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.Meters.Request {
    public struct DeactivateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Meters.Request {
    @Form(keys: .snake)
    public struct Deactivate: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.Meters.Request {
    public struct ReactivateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Meters.Request {
    @Form(keys: .snake)
    public struct Reactivate: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.Meters {
    public enum Reply {}
}

extension StripeContracts2.Billing.Meters.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.BillingMeter]
        public var hasMore: Bool
        public let object: StripeContracts2.Billing.Meters.Reply.List.Object
        public var url: String

        public init(data: [Stripe.BillingMeter], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.BillingMeter], hasMore: Bool, object: StripeContracts2.Billing.Meters.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.Billing.Meters.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.Meters.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
    }
}

extension StripeContracts2.Billing.Meters.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.Meters.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts2.Billing.Meters.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.Meters.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Meters.Request.Create.CustomerMapping.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.Meters.Request.Create.CustomerMapping {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case byId = "by_id"
    }
}

extension StripeContracts2.Billing.Meters.Request.Create.DefaultAggregation.Formula {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.Meters.Request.Create.DefaultAggregation {
    public enum Formula: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case count
        case last
        case sum
    }
}

extension StripeContracts2.Billing.Meters.Request.Create.EventTimeWindow {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.Meters.Request.Create {
    @Form(keys: .snake)
    public struct CustomerMapping: Hashable, Sendable, Form.Coded {
        public var eventPayloadKey: String
        public let type: StripeContracts2.Billing.Meters.Request.Create.CustomerMapping.TypeValue

        public init(eventPayloadKey: String) {
            self.eventPayloadKey = eventPayloadKey
            self.type = .byId
        }

        private init(eventPayloadKey: String, type: StripeContracts2.Billing.Meters.Request.Create.CustomerMapping.TypeValue) {
            self.eventPayloadKey = eventPayloadKey
            self.type = type
        }
    }
}

extension StripeContracts2.Billing.Meters.Request.Create {
    @Form(keys: .snake)
    public struct DefaultAggregation: Hashable, Sendable, Form.Coded {
        public var formula: StripeContracts2.Billing.Meters.Request.Create.DefaultAggregation.Formula

        public init(formula: StripeContracts2.Billing.Meters.Request.Create.DefaultAggregation.Formula) {
            self.formula = formula
        }
    }
}

extension StripeContracts2.Billing.Meters.Request.Create {
    public enum EventTimeWindow: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case hour
    }
}

extension StripeContracts2.Billing.Meters.Request.Create {
    @Form(keys: .snake)
    public struct ValueSettings: Hashable, Sendable, Form.Coded {
        public var eventPayloadKey: String

        public init(eventPayloadKey: String) {
            self.eventPayloadKey = eventPayloadKey
        }
    }
}

extension StripeContracts2.Billing.Meters.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.Meters.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Meters.Request.DeactivateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.Meters.Request.DeactivateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Meters.Request.ReactivateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.Meters.Request.ReactivateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
