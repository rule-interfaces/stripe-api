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

extension StripeContracts2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts2.Billing.Alerts.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.Billing.Alerts.Reply.List
            func create(_ headers: StripeContracts2.Billing.Alerts.Request.CreateHeaders, _ request: StripeContracts2.Billing.Alerts.Request.Create) async throws(Stripe.Failure) -> Stripe.BillingAlert
            func get(id: String, _ query: StripeContracts2.Billing.Alerts.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.BillingAlert
            func activate(
                id: String,
                _ headers: StripeContracts2.Billing.Alerts.Request.ActivateHeaders,
                _ request: StripeContracts2.Billing.Alerts.Request.Activate
            ) async throws(Stripe.Failure) -> Stripe.BillingAlert
            func archive(
                id: String,
                _ headers: StripeContracts2.Billing.Alerts.Request.ArchiveHeaders,
                _ request: StripeContracts2.Billing.Alerts.Request.Archive
            ) async throws(Stripe.Failure) -> Stripe.BillingAlert
            func deactivate(
                id: String,
                _ headers: StripeContracts2.Billing.Alerts.Request.DeactivateHeaders,
                _ request: StripeContracts2.Billing.Alerts.Request.Deactivate
            ) async throws(Stripe.Failure) -> Stripe.BillingAlert
        }
    }
}

extension StripeContracts2.Billing.Alerts: HTTP.Interface {}

extension StripeContracts2.Billing.Alerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/alerts"
        HTTP.Query.form(StripeContracts2.Billing.Alerts.Request.ListQuery.self)
    }
}

extension StripeContracts2.Billing.Alerts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/alerts"
        HTTP.Header.record(StripeContracts2.Billing.Alerts.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.Alerts.Request.Create.self)
    }
}

extension StripeContracts2.Billing.Alerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/alerts"
        \.id
        HTTP.Query.form(StripeContracts2.Billing.Alerts.Request.GetQuery.self)
    }
}

extension StripeContracts2.Billing.Alerts.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/alerts"
        \.id
        "activate"
        HTTP.Header.record(StripeContracts2.Billing.Alerts.Request.ActivateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.Alerts.Request.Activate.self)
    }
}

extension StripeContracts2.Billing.Alerts.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/alerts"
        \.id
        "archive"
        HTTP.Header.record(StripeContracts2.Billing.Alerts.Request.ArchiveHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.Alerts.Request.Archive.self)
    }
}

extension StripeContracts2.Billing.Alerts.Deactivate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/alerts"
        \.id
        "deactivate"
        HTTP.Header.record(StripeContracts2.Billing.Alerts.Request.DeactivateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.Alerts.Request.Deactivate.self)
    }
}

extension StripeContracts2.Billing.Alerts {
    public enum Request {}
}

extension StripeContracts2.Billing.Alerts.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var alertType: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var meter: String?
        public var startingAfter: String?

        public init(alertType: String? = nil, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, meter: String? = nil, startingAfter: String? = nil) {
            self.alertType = alertType
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.meter = meter
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public let alertType: StripeContracts2.Billing.Alerts.Request.Create.AlertType
        public var title: String
        public var expand: [String]?
        public var usageThreshold: StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold?

        public init(title: String, expand: [String]? = nil, usageThreshold: StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold? = nil) {
            self.title = title
            self.expand = expand
            self.usageThreshold = usageThreshold
            self.alertType = .usageThreshold
        }

        private init(
            alertType: StripeContracts2.Billing.Alerts.Request.Create.AlertType,
            title: String,
            expand: [String]?,
            usageThreshold: StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold?
        ) {
            self.alertType = alertType
            self.title = title
            self.expand = expand
            self.usageThreshold = usageThreshold
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request {
    public struct ActivateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request {
    @Form(keys: .snake)
    public struct Activate: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request {
    public struct ArchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request {
    @Form(keys: .snake)
    public struct Archive: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request {
    public struct DeactivateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request {
    @Form(keys: .snake)
    public struct Deactivate: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.Alerts {
    public enum Reply {}
}

extension StripeContracts2.Billing.Alerts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.BillingAlert]
        public var hasMore: Bool
        public let object: StripeContracts2.Billing.Alerts.Reply.List.Object
        public var url: String

        public init(data: [Stripe.BillingAlert], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.BillingAlert], hasMore: Bool, object: StripeContracts2.Billing.Alerts.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.Billing.Alerts.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.Alerts.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts2.Billing.Alerts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.Alerts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request.Create.AlertType {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold.Filters.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold.Filters {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
    }
}

extension StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold.Recurrence {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold {
    @Form(keys: .snake)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold.Filters.TypeValue
        public var customer: String?

        public init(customer: String? = nil) {
            self.customer = customer
            self.type = .customer
        }

        private init(type: StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold.Filters.TypeValue, customer: String?) {
            self.type = type
            self.customer = customer
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold {
    public enum Recurrence: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
    }
}

extension StripeContracts2.Billing.Alerts.Request.Create {
    public enum AlertType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case usageThreshold = "usage_threshold"
    }
}

extension StripeContracts2.Billing.Alerts.Request.Create {
    @Form(keys: .snake)
    public struct UsageThreshold: Hashable, Sendable, Form.Coded {
        public var gte: Int64
        public var meter: String
        public let recurrence: StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold.Recurrence
        public var filters: [StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold.Filters]?

        public init(gte: Int64, meter: String, filters: [StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold.Filters]? = nil) {
            self.gte = gte
            self.meter = meter
            self.filters = filters
            self.recurrence = .oneTime
        }

        private init(
            gte: Int64,
            meter: String,
            recurrence: StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold.Recurrence,
            filters: [StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold.Filters]?
        ) {
            self.gte = gte
            self.meter = meter
            self.recurrence = recurrence
            self.filters = filters
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request.ActivateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.Alerts.Request.ActivateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request.ArchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.Alerts.Request.ArchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.Alerts.Request.DeactivateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.Alerts.Request.DeactivateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
