public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
import Form_ISO_4217
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import ISO_4217
public import Interface
public import JSON
import JSON_Decimal
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubscriptionSchedules: SubscriptionSchedules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts7.SubscriptionSchedules.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts7.SubscriptionSchedules.Reply.List
            func create(
                _ headers: StripeContracts7.SubscriptionSchedules.Request.CreateHeaders,
                _ request: StripeContracts7.SubscriptionSchedules.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.SubscriptionSchedule
            func get(schedule: String, _ query: StripeContracts7.SubscriptionSchedules.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.SubscriptionSchedule
            func update(
                schedule: String,
                _ headers: StripeContracts7.SubscriptionSchedules.Request.UpdateHeaders,
                _ request: StripeContracts7.SubscriptionSchedules.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.SubscriptionSchedule
            func cancel(
                schedule: String,
                _ headers: StripeContracts7.SubscriptionSchedules.Request.CancelHeaders,
                _ request: StripeContracts7.SubscriptionSchedules.Request.Cancel
            ) async throws(Stripe.Failure) -> Stripe.SubscriptionSchedule
            func release(
                schedule: String,
                _ headers: StripeContracts7.SubscriptionSchedules.Request.ReleaseHeaders,
                _ request: StripeContracts7.SubscriptionSchedules.Request.Release
            ) async throws(Stripe.Failure) -> Stripe.SubscriptionSchedule
        }
    }
}

extension StripeContracts7.SubscriptionSchedules: HTTP.Interface {}

extension StripeContracts7.SubscriptionSchedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/subscription_schedules"
        HTTP.Query.form(StripeContracts7.SubscriptionSchedules.Request.ListQuery.self)
    }
}

extension StripeContracts7.SubscriptionSchedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/subscription_schedules"
        HTTP.Header.record(StripeContracts7.SubscriptionSchedules.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts7.SubscriptionSchedules.Request.Create.self)
    }
}

extension StripeContracts7.SubscriptionSchedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/subscription_schedules"
        \.schedule
        HTTP.Query.form(StripeContracts7.SubscriptionSchedules.Request.GetQuery.self)
    }
}

extension StripeContracts7.SubscriptionSchedules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/subscription_schedules"
        \.schedule
        HTTP.Header.record(StripeContracts7.SubscriptionSchedules.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts7.SubscriptionSchedules.Request.Update.self)
    }
}

extension StripeContracts7.SubscriptionSchedules.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/subscription_schedules"
        \.schedule
        "cancel"
        HTTP.Header.record(StripeContracts7.SubscriptionSchedules.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts7.SubscriptionSchedules.Request.Cancel.self)
    }
}

extension StripeContracts7.SubscriptionSchedules.Release: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/subscription_schedules"
        \.schedule
        "release"
        HTTP.Header.record(StripeContracts7.SubscriptionSchedules.Request.ReleaseHeaders.self)
        HTTP.Body.form(StripeContracts7.SubscriptionSchedules.Request.Release.self)
    }
}

extension StripeContracts7.SubscriptionSchedules {
    public enum Request {}
}

extension StripeContracts7.SubscriptionSchedules.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var canceledAt: StripeContracts7.SubscriptionSchedules.Request.ListQuery.CanceledAt?
        public var completedAt: StripeContracts7.SubscriptionSchedules.Request.ListQuery.CompletedAt?
        public var created: StripeContracts7.SubscriptionSchedules.Request.ListQuery.Created?
        public var customer: String?
        public var customerAccount: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var releasedAt: StripeContracts7.SubscriptionSchedules.Request.ListQuery.ReleasedAt?
        public var scheduled: Bool?
        public var startingAfter: String?

        public init(
            canceledAt: StripeContracts7.SubscriptionSchedules.Request.ListQuery.CanceledAt? = nil,
            completedAt: StripeContracts7.SubscriptionSchedules.Request.ListQuery.CompletedAt? = nil,
            created: StripeContracts7.SubscriptionSchedules.Request.ListQuery.Created? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            releasedAt: StripeContracts7.SubscriptionSchedules.Request.ListQuery.ReleasedAt? = nil,
            scheduled: Bool? = nil,
            startingAfter: String? = nil
        ) {
            self.canceledAt = canceledAt
            self.completedAt = completedAt
            self.created = created
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.releasedAt = releasedAt
            self.scheduled = scheduled
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var billingMode: StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode?
        public var customer: String?
        public var customerAccount: String?
        public var defaultSettings: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings?
        public var endBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.EndBehavior?
        public var expand: [String]?
        public var fromSubscription: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var pauseSchedules: [StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules]?
        public var phases: [StripeContracts7.SubscriptionSchedules.Request.Create.Phases]?
        public var startDate: StripeContracts7.SubscriptionSchedules.Request.Create.StartDate?

        public init(
            billingMode: StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            defaultSettings: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings? = nil,
            endBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.EndBehavior? = nil,
            expand: [String]? = nil,
            fromSubscription: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            pauseSchedules: [StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules]? = nil,
            phases: [StripeContracts7.SubscriptionSchedules.Request.Create.Phases]? = nil,
            startDate: StripeContracts7.SubscriptionSchedules.Request.Create.StartDate? = nil
        ) {
            self.billingMode = billingMode
            self.customer = customer
            self.customerAccount = customerAccount
            self.defaultSettings = defaultSettings
            self.endBehavior = endBehavior
            self.expand = expand
            self.fromSubscription = fromSubscription
            self.metadata = metadata
            self.pauseSchedules = pauseSchedules
            self.phases = phases
            self.startDate = startDate
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var defaultSettings: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings?
        public var endBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.EndBehavior?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var pauseSchedules: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules]>?
        public var phases: [StripeContracts7.SubscriptionSchedules.Request.Update.Phases]?
        public var prorationBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.ProrationBehavior?

        public init(
            defaultSettings: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings? = nil,
            endBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.EndBehavior? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            pauseSchedules: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules]>? = nil,
            phases: [StripeContracts7.SubscriptionSchedules.Request.Update.Phases]? = nil,
            prorationBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.ProrationBehavior? = nil
        ) {
            self.defaultSettings = defaultSettings
            self.endBehavior = endBehavior
            self.expand = expand
            self.metadata = metadata
            self.pauseSchedules = pauseSchedules
            self.phases = phases
            self.prorationBehavior = prorationBehavior
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var invoiceNow: Bool?
        public var prorate: Bool?

        public init(expand: [String]? = nil, invoiceNow: Bool? = nil, prorate: Bool? = nil) {
            self.expand = expand
            self.invoiceNow = invoiceNow
            self.prorate = prorate
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request {
    public struct ReleaseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request {
    @Form(keys: .snake)
    public struct Release: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var preserveCancelDate: Bool?

        public init(expand: [String]? = nil, preserveCancelDate: Bool? = nil) {
            self.expand = expand
            self.preserveCancelDate = preserveCancelDate
        }
    }
}

extension StripeContracts7.SubscriptionSchedules {
    public enum Reply {}
}

extension StripeContracts7.SubscriptionSchedules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.SubscriptionSchedule]
        public var hasMore: Bool
        public let object: StripeContracts7.SubscriptionSchedules.Reply.List.Object
        public var url: String

        public init(data: [Stripe.SubscriptionSchedule], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.SubscriptionSchedule], hasMore: Bool, object: StripeContracts7.SubscriptionSchedules.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ListQuery.CanceledAt {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts7.SubscriptionSchedules.Request.ListQuery.CanceledAt.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts7.SubscriptionSchedules.Request.ListQuery.CanceledAt.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ListQuery.CanceledAt {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ListQuery.CompletedAt {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts7.SubscriptionSchedules.Request.ListQuery.CompletedAt.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts7.SubscriptionSchedules.Request.ListQuery.CompletedAt.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ListQuery.CompletedAt {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts7.SubscriptionSchedules.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts7.SubscriptionSchedules.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ListQuery.ReleasedAt {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts7.SubscriptionSchedules.Request.ListQuery.ReleasedAt.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts7.SubscriptionSchedules.Request.ListQuery.ReleasedAt.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ListQuery.ReleasedAt {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ListQuery {
    public indirect enum CanceledAt: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts7.SubscriptionSchedules.Request.ListQuery.CanceledAt.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ListQuery {
    public indirect enum CompletedAt: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts7.SubscriptionSchedules.Request.ListQuery.CompletedAt.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts7.SubscriptionSchedules.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ListQuery {
    public indirect enum ReleasedAt: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts7.SubscriptionSchedules.Request.ListQuery.ReleasedAt.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts7.SubscriptionSchedules.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.SubscriptionSchedules.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode.Flexible.ProrationDiscounts {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode.Flexible {
    public enum ProrationDiscounts: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case included
        case itemized
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode {
    @Form(keys: .snake)
    public struct Flexible: Hashable, Sendable, Form.Coded {
        public var prorationDiscounts: StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode.Flexible.ProrationDiscounts?

        public init(prorationDiscounts: StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode.Flexible.ProrationDiscounts? = nil) {
            self.prorationDiscounts = prorationDiscounts
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case classic
        case flexible
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.BillingCycleAnchor {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.InvoiceSettings.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.InvoiceSettings.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.InvoiceSettings {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.InvoiceSettings {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.InvoiceSettings.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.InvoiceSettings.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings {
    public enum BillingCycleAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case phaseStart = "phase_start"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var amountGte: Int64?
        public var resetBillingCycleAnchor: Bool?

        public init(amountGte: Int64? = nil, resetBillingCycleAnchor: Bool? = nil) {
            self.amountGte = amountGte
            self.resetBillingCycleAnchor = resetBillingCycleAnchor
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var customFields: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.InvoiceSettings.CustomFields]>?
        public var daysUntilDue: Int64?
        public var description: Stripe.Change<String>?
        public var footer: Stripe.Change<String>?
        public var issuer: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.InvoiceSettings.Issuer?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            customFields: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.InvoiceSettings.CustomFields]>? = nil,
            daysUntilDue: Int64? = nil,
            description: Stripe.Change<String>? = nil,
            footer: Stripe.Change<String>? = nil,
            issuer: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.InvoiceSettings.Issuer? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.customFields = customFields
            self.daysUntilDue = daysUntilDue
            self.description = description
            self.footer = footer
            self.issuer = issuer
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amountPercent: Double?

        public init(destination: String, amountPercent: Double? = nil) {
            self.destination = destination
            self.amountPercent = amountPercent
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.EndBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.PauseAt.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.PauseAt {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case now
        case timestamp
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case pauseAt = "pause_at"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case itemCurrentPeriodStart = "item_current_period_start"
        case none
        case pauseAt = "pause_at"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor {
    @Form(keys: .snake)
    public struct OutstandingUsageThrough: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough.TypeValue?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor {
    @Form(keys: .snake)
    public struct UnusedTimeFrom: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom.TypeValue?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.InvoicingBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings {
    @Form(keys: .snake)
    public struct BillFor: Hashable, Sendable, Form.Coded {
        public var outstandingUsageThrough: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough?
        public var unusedTimeFrom: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom?

        public init(
            outstandingUsageThrough: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough? = nil,
            unusedTimeFrom: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom? = nil
        ) {
            self.outstandingUsageThrough = outstandingUsageThrough
            self.unusedTimeFrom = unusedTimeFrom
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings {
    public enum InvoicingBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoice
        case pendingInvoiceItem = "pending_invoice_item"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause {
    @Form(keys: .snake)
    public struct PauseAt: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.PauseAt.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.PauseAt.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause {
    @Form(keys: .snake)
    public struct Settings: Hashable, Sendable, Form.Coded {
        public var billFor: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor?
        public var invoicingBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.InvoicingBehavior?
        public var type: String?

        public init(
            billFor: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.BillFor? = nil,
            invoicingBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings.InvoicingBehavior? = nil,
            type: String? = nil
        ) {
            self.billFor = billFor
            self.invoicingBehavior = invoicingBehavior
            self.type = type
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt.Duration.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt.Duration {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt {
    @Form(keys: .snake)
    public struct Duration: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt.Duration.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt.Duration.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case duration
        case now
        case timestamp
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings.BillingCycleAnchor {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings.PaymentBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings {
    public enum BillingCycleAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case resumeAt = "resume_at"
        case unchanged
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings {
    public enum PaymentBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case resumeOnPaymentAttempt = "resume_on_payment_attempt"
        case resumeOnPaymentSuccess = "resume_on_payment_success"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume {
    @Form(keys: .snake)
    public struct ResumeAt: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt.TypeValue
        public var duration: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt.Duration?
        public var timestamp: Int64?

        public init(
            type: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt.TypeValue,
            duration: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt.Duration? = nil,
            timestamp: Int64? = nil
        ) {
            self.type = type
            self.duration = duration
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume {
    @Form(keys: .snake)
    public struct Settings: Hashable, Sendable, Form.Coded {
        public var billingCycleAnchor: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings.BillingCycleAnchor?
        public var paymentBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings.PaymentBehavior?
        public var prorationBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings.ProrationBehavior?

        public init(
            billingCycleAnchor: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings.BillingCycleAnchor? = nil,
            paymentBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings.PaymentBehavior? = nil,
            prorationBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings.ProrationBehavior? = nil
        ) {
            self.billingCycleAnchor = billingCycleAnchor
            self.paymentBehavior = paymentBehavior
            self.prorationBehavior = prorationBehavior
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules {
    @Form(keys: .snake)
    public struct Pause: Hashable, Sendable, Form.Coded {
        public var pauseAt: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.PauseAt
        public var settings: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings?

        public init(
            pauseAt: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.PauseAt,
            settings: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause.Settings? = nil
        ) {
            self.pauseAt = pauseAt
            self.settings = settings
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules {
    @Form(keys: .snake)
    public struct Resume: Hashable, Sendable, Form.Coded {
        public var resumeAt: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt
        public var settings: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings?

        public init(
            resumeAt: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.ResumeAt,
            settings: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume.Settings? = nil
        ) {
            self.resumeAt = resumeAt
            self.settings = settings
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period.End.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period.End {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minItemPeriodEnd = "min_item_period_end"
        case phaseEnd = "phase_end"
        case timestamp
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period.Start.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period.Start {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case maxItemPeriodStart = "max_item_period_start"
        case phaseStart = "phase_start"
        case timestamp
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period {
    @Form(keys: .snake)
    public struct End: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period.End.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period.End.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period {
    @Form(keys: .snake)
    public struct Start: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period.Start.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period.Start.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems {
    @Form(keys: .snake)
    public struct Period: Hashable, Sendable, Form.Coded {
        public var end: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period.End
        public var start: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period.Start

        public init(
            end: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period.End,
            start: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period.Start
        ) {
            self.end = end
            self.start = start
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var taxBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            taxBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.BillingCycleAnchor {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Duration.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Duration {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.InvoiceSettings.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.InvoiceSettings.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.InvoiceSettings {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.InvoiceSettings {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.InvoiceSettings.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.InvoiceSettings.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var usageGte: Int64

        public init(usageGte: Int64) {
            self.usageGte = usageGte
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var recurring: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData.Recurring
        public var taxBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            recurring: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData.Recurring,
            taxBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases {
    @Form(keys: .snake)
    public struct AddInvoiceItems: Hashable, Sendable, Form.Coded {
        public var discountable: Bool?
        public var discounts: [StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Discounts]?
        public var metadata: [String: String]?
        public var period: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period?
        public var price: String?
        public var priceData: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            discountable: Bool? = nil,
            discounts: [StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Discounts]? = nil,
            metadata: [String: String]? = nil,
            period: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.Period? = nil,
            price: String? = nil,
            priceData: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.discountable = discountable
            self.discounts = discounts
            self.metadata = metadata
            self.period = period
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases {
    public enum BillingCycleAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case phaseStart = "phase_start"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var amountGte: Int64?
        public var resetBillingCycleAnchor: Bool?

        public init(amountGte: Int64? = nil, resetBillingCycleAnchor: Bool? = nil) {
            self.amountGte = amountGte
            self.resetBillingCycleAnchor = resetBillingCycleAnchor
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases {
    @Form(keys: .snake)
    public struct Duration: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Duration.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Duration.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var customFields: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Create.Phases.InvoiceSettings.CustomFields]>?
        public var daysUntilDue: Int64?
        public var description: Stripe.Change<String>?
        public var footer: Stripe.Change<String>?
        public var issuer: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.InvoiceSettings.Issuer?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            customFields: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Create.Phases.InvoiceSettings.CustomFields]>? = nil,
            daysUntilDue: Int64? = nil,
            description: Stripe.Change<String>? = nil,
            footer: Stripe.Change<String>? = nil,
            issuer: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.InvoiceSettings.Issuer? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.customFields = customFields
            self.daysUntilDue = daysUntilDue
            self.description = description
            self.footer = footer
            self.issuer = issuer
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases {
    @Form(keys: .snake)
    public struct Items: Hashable, Sendable, Form.Coded {
        public var billingThresholds: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.BillingThresholds>?
        public var discounts: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.Discounts]>?
        public var metadata: [String: String]?
        public var price: String?
        public var priceData: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            billingThresholds: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.BillingThresholds>? = nil,
            discounts: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.Discounts]>? = nil,
            metadata: [String: String]? = nil,
            price: String? = nil,
            priceData: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.billingThresholds = billingThresholds
            self.discounts = discounts
            self.metadata = metadata
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.Phases {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amountPercent: Double?

        public init(destination: String, amountPercent: Double? = nil) {
            self.destination = destination
            self.amountPercent = amountPercent
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create.StartDate {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if let value = Stripe.read(String.fields, node) { return .now(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .now(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create {
    @Form(keys: .snake)
    public struct BillingMode: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode.TypeValue
        public var flexible: StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode.Flexible?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode.TypeValue, flexible: StripeContracts7.SubscriptionSchedules.Request.Create.BillingMode.Flexible? = nil) {
            self.type = type
            self.flexible = flexible
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create {
    @Form(keys: .snake)
    public struct DefaultSettings: Hashable, Sendable, Form.Coded {
        public var applicationFeePercent: Double?
        public var automaticTax: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.AutomaticTax?
        public var billingCycleAnchor: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.BillingCycleAnchor?
        public var billingThresholds: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.BillingThresholds>?
        public var collectionMethod: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.CollectionMethod?
        public var defaultPaymentMethod: String?
        public var description: Stripe.Change<String>?
        public var invoiceSettings: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.InvoiceSettings?
        public var onBehalfOf: Stripe.Change<String>?
        public var transferData: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.TransferData>?

        public init(
            applicationFeePercent: Double? = nil,
            automaticTax: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.AutomaticTax? = nil,
            billingCycleAnchor: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.BillingCycleAnchor? = nil,
            billingThresholds: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.BillingThresholds>? = nil,
            collectionMethod: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.CollectionMethod? = nil,
            defaultPaymentMethod: String? = nil,
            description: Stripe.Change<String>? = nil,
            invoiceSettings: StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.InvoiceSettings? = nil,
            onBehalfOf: Stripe.Change<String>? = nil,
            transferData: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Create.DefaultSettings.TransferData>? = nil
        ) {
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.billingCycleAnchor = billingCycleAnchor
            self.billingThresholds = billingThresholds
            self.collectionMethod = collectionMethod
            self.defaultPaymentMethod = defaultPaymentMethod
            self.description = description
            self.invoiceSettings = invoiceSettings
            self.onBehalfOf = onBehalfOf
            self.transferData = transferData
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create {
    public enum EndBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancel
        case none
        case release
        case renew
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create {
    @Form(keys: .snake)
    public struct PauseSchedules: Hashable, Sendable, Form.Coded {
        public var key: String?
        public var pause: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause?
        public var resume: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume?

        public init(
            key: String? = nil,
            pause: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Pause? = nil,
            resume: StripeContracts7.SubscriptionSchedules.Request.Create.PauseSchedules.Resume? = nil
        ) {
            self.key = key
            self.pause = pause
            self.resume = resume
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create {
    @Form(keys: .snake)
    public struct Phases: Hashable, Sendable, Form.Coded {
        public var items: [StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items]
        public var addInvoiceItems: [StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems]?
        public var applicationFeePercent: Double?
        public var automaticTax: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AutomaticTax?
        public var billingCycleAnchor: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.BillingCycleAnchor?
        public var billingThresholds: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Create.Phases.BillingThresholds>?
        public var collectionMethod: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.CollectionMethod?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var defaultPaymentMethod: String?
        public var defaultTaxRates: Stripe.Change<[String]>?
        public var description: Stripe.Change<String>?
        public var discounts: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Discounts]>?
        public var duration: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Duration?
        public var endDate: Int64?
        public var invoiceSettings: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.InvoiceSettings?
        public var metadata: [String: String]?
        public var onBehalfOf: String?
        public var prorationBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.ProrationBehavior?
        public var transferData: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.TransferData?
        public var trial: Bool?
        public var trialEnd: Int64?

        public init(
            items: [StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Items],
            addInvoiceItems: [StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AddInvoiceItems]? = nil,
            applicationFeePercent: Double? = nil,
            automaticTax: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.AutomaticTax? = nil,
            billingCycleAnchor: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.BillingCycleAnchor? = nil,
            billingThresholds: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Create.Phases.BillingThresholds>? = nil,
            collectionMethod: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.CollectionMethod? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            defaultPaymentMethod: String? = nil,
            defaultTaxRates: Stripe.Change<[String]>? = nil,
            description: Stripe.Change<String>? = nil,
            discounts: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Discounts]>? = nil,
            duration: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.Duration? = nil,
            endDate: Int64? = nil,
            invoiceSettings: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.InvoiceSettings? = nil,
            metadata: [String: String]? = nil,
            onBehalfOf: String? = nil,
            prorationBehavior: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.ProrationBehavior? = nil,
            transferData: StripeContracts7.SubscriptionSchedules.Request.Create.Phases.TransferData? = nil,
            trial: Bool? = nil,
            trialEnd: Int64? = nil
        ) {
            self.items = items
            self.addInvoiceItems = addInvoiceItems
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.billingCycleAnchor = billingCycleAnchor
            self.billingThresholds = billingThresholds
            self.collectionMethod = collectionMethod
            self.currency = currency
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.discounts = discounts
            self.duration = duration
            self.endDate = endDate
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
            self.prorationBehavior = prorationBehavior
            self.transferData = transferData
            self.trial = trial
            self.trialEnd = trialEnd
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Create {
    public indirect enum StartDate: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case now(String)
        case other(String)
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.SubscriptionSchedules.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.BillingCycleAnchor {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.InvoiceSettings.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.InvoiceSettings.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.InvoiceSettings {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.InvoiceSettings {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.InvoiceSettings.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.InvoiceSettings.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings {
    public enum BillingCycleAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case phaseStart = "phase_start"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var amountGte: Int64?
        public var resetBillingCycleAnchor: Bool?

        public init(amountGte: Int64? = nil, resetBillingCycleAnchor: Bool? = nil) {
            self.amountGte = amountGte
            self.resetBillingCycleAnchor = resetBillingCycleAnchor
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var customFields: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.InvoiceSettings.CustomFields]>?
        public var daysUntilDue: Int64?
        public var description: Stripe.Change<String>?
        public var footer: Stripe.Change<String>?
        public var issuer: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.InvoiceSettings.Issuer?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            customFields: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.InvoiceSettings.CustomFields]>? = nil,
            daysUntilDue: Int64? = nil,
            description: Stripe.Change<String>? = nil,
            footer: Stripe.Change<String>? = nil,
            issuer: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.InvoiceSettings.Issuer? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.customFields = customFields
            self.daysUntilDue = daysUntilDue
            self.description = description
            self.footer = footer
            self.issuer = issuer
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amountPercent: Double?

        public init(destination: String, amountPercent: Double? = nil) {
            self.destination = destination
            self.amountPercent = amountPercent
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.EndBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.PauseAt.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.PauseAt {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case now
        case timestamp
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case pauseAt = "pause_at"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case itemCurrentPeriodStart = "item_current_period_start"
        case none
        case pauseAt = "pause_at"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor {
    @Form(keys: .snake)
    public struct OutstandingUsageThrough: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough.TypeValue?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor {
    @Form(keys: .snake)
    public struct UnusedTimeFrom: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom.TypeValue?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.InvoicingBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings {
    @Form(keys: .snake)
    public struct BillFor: Hashable, Sendable, Form.Coded {
        public var outstandingUsageThrough: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough?
        public var unusedTimeFrom: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom?

        public init(
            outstandingUsageThrough: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough? = nil,
            unusedTimeFrom: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom? = nil
        ) {
            self.outstandingUsageThrough = outstandingUsageThrough
            self.unusedTimeFrom = unusedTimeFrom
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings {
    public enum InvoicingBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoice
        case pendingInvoiceItem = "pending_invoice_item"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause {
    @Form(keys: .snake)
    public struct PauseAt: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.PauseAt.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.PauseAt.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause {
    @Form(keys: .snake)
    public struct Settings: Hashable, Sendable, Form.Coded {
        public var billFor: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor?
        public var invoicingBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.InvoicingBehavior?
        public var type: String?

        public init(
            billFor: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.BillFor? = nil,
            invoicingBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings.InvoicingBehavior? = nil,
            type: String? = nil
        ) {
            self.billFor = billFor
            self.invoicingBehavior = invoicingBehavior
            self.type = type
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt.Duration.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt.Duration {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt {
    @Form(keys: .snake)
    public struct Duration: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt.Duration.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt.Duration.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case duration
        case now
        case timestamp
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings.BillingCycleAnchor {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings.PaymentBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings {
    public enum BillingCycleAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case resumeAt = "resume_at"
        case unchanged
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings {
    public enum PaymentBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case resumeOnPaymentAttempt = "resume_on_payment_attempt"
        case resumeOnPaymentSuccess = "resume_on_payment_success"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume {
    @Form(keys: .snake)
    public struct ResumeAt: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt.TypeValue
        public var duration: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt.Duration?
        public var timestamp: Int64?

        public init(
            type: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt.TypeValue,
            duration: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt.Duration? = nil,
            timestamp: Int64? = nil
        ) {
            self.type = type
            self.duration = duration
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume {
    @Form(keys: .snake)
    public struct Settings: Hashable, Sendable, Form.Coded {
        public var billingCycleAnchor: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings.BillingCycleAnchor?
        public var paymentBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings.PaymentBehavior?
        public var prorationBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings.ProrationBehavior?

        public init(
            billingCycleAnchor: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings.BillingCycleAnchor? = nil,
            paymentBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings.PaymentBehavior? = nil,
            prorationBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings.ProrationBehavior? = nil
        ) {
            self.billingCycleAnchor = billingCycleAnchor
            self.paymentBehavior = paymentBehavior
            self.prorationBehavior = prorationBehavior
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules {
    @Form(keys: .snake)
    public struct Pause: Hashable, Sendable, Form.Coded {
        public var pauseAt: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.PauseAt?
        public var settings: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings?

        public init(
            pauseAt: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.PauseAt? = nil,
            settings: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause.Settings? = nil
        ) {
            self.pauseAt = pauseAt
            self.settings = settings
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules {
    @Form(keys: .snake)
    public struct Resume: Hashable, Sendable, Form.Coded {
        public var resumeAt: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt?
        public var settings: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings?

        public init(
            resumeAt: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.ResumeAt? = nil,
            settings: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume.Settings? = nil
        ) {
            self.resumeAt = resumeAt
            self.settings = settings
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period.End.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period.End {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minItemPeriodEnd = "min_item_period_end"
        case phaseEnd = "phase_end"
        case timestamp
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period.Start.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period.Start {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case maxItemPeriodStart = "max_item_period_start"
        case phaseStart = "phase_start"
        case timestamp
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period {
    @Form(keys: .snake)
    public struct End: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period.End.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period.End.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period {
    @Form(keys: .snake)
    public struct Start: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period.Start.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period.Start.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems {
    @Form(keys: .snake)
    public struct Period: Hashable, Sendable, Form.Coded {
        public var end: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period.End
        public var start: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period.Start

        public init(
            end: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period.End,
            start: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period.Start
        ) {
            self.end = end
            self.start = start
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var taxBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            taxBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.BillingCycleAnchor {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Duration.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Duration {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.EndDate {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if let value = Stripe.read(String.fields, node) { return .now(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .now(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.InvoiceSettings.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.InvoiceSettings.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.InvoiceSettings {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.InvoiceSettings {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.InvoiceSettings.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.InvoiceSettings.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var usageGte: Int64

        public init(usageGte: Int64) {
            self.usageGte = usageGte
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var recurring: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData.Recurring
        public var taxBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            recurring: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData.Recurring,
            taxBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.StartDate {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if let value = Stripe.read(String.fields, node) { return .now(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .now(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases.TrialEnd {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if let value = Stripe.read(String.fields, node) { return .now(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .now(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    @Form(keys: .snake)
    public struct AddInvoiceItems: Hashable, Sendable, Form.Coded {
        public var discountable: Bool?
        public var discounts: [StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Discounts]?
        public var metadata: [String: String]?
        public var period: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period?
        public var price: String?
        public var priceData: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            discountable: Bool? = nil,
            discounts: [StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Discounts]? = nil,
            metadata: [String: String]? = nil,
            period: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.Period? = nil,
            price: String? = nil,
            priceData: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.discountable = discountable
            self.discounts = discounts
            self.metadata = metadata
            self.period = period
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    public enum BillingCycleAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case phaseStart = "phase_start"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var amountGte: Int64?
        public var resetBillingCycleAnchor: Bool?

        public init(amountGte: Int64? = nil, resetBillingCycleAnchor: Bool? = nil) {
            self.amountGte = amountGte
            self.resetBillingCycleAnchor = resetBillingCycleAnchor
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    @Form(keys: .snake)
    public struct Duration: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Duration.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Duration.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    public indirect enum EndDate: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case now(String)
        case other(String)
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var customFields: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Update.Phases.InvoiceSettings.CustomFields]>?
        public var daysUntilDue: Int64?
        public var description: Stripe.Change<String>?
        public var footer: Stripe.Change<String>?
        public var issuer: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.InvoiceSettings.Issuer?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            customFields: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Update.Phases.InvoiceSettings.CustomFields]>? = nil,
            daysUntilDue: Int64? = nil,
            description: Stripe.Change<String>? = nil,
            footer: Stripe.Change<String>? = nil,
            issuer: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.InvoiceSettings.Issuer? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.customFields = customFields
            self.daysUntilDue = daysUntilDue
            self.description = description
            self.footer = footer
            self.issuer = issuer
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    @Form(keys: .snake)
    public struct Items: Hashable, Sendable, Form.Coded {
        public var billingThresholds: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.BillingThresholds>?
        public var discounts: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.Discounts]>?
        public var metadata: [String: String]?
        public var price: String?
        public var priceData: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            billingThresholds: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.BillingThresholds>? = nil,
            discounts: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.Discounts]>? = nil,
            metadata: [String: String]? = nil,
            price: String? = nil,
            priceData: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.billingThresholds = billingThresholds
            self.discounts = discounts
            self.metadata = metadata
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    public indirect enum StartDate: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case now(String)
        case other(String)
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amountPercent: Double?

        public init(destination: String, amountPercent: Double? = nil) {
            self.destination = destination
            self.amountPercent = amountPercent
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.Phases {
    public indirect enum TrialEnd: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case now(String)
        case other(String)
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update {
    @Form(keys: .snake)
    public struct DefaultSettings: Hashable, Sendable, Form.Coded {
        public var applicationFeePercent: Double?
        public var automaticTax: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.AutomaticTax?
        public var billingCycleAnchor: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.BillingCycleAnchor?
        public var billingThresholds: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.BillingThresholds>?
        public var collectionMethod: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.CollectionMethod?
        public var defaultPaymentMethod: String?
        public var description: Stripe.Change<String>?
        public var invoiceSettings: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.InvoiceSettings?
        public var onBehalfOf: Stripe.Change<String>?
        public var transferData: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.TransferData>?

        public init(
            applicationFeePercent: Double? = nil,
            automaticTax: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.AutomaticTax? = nil,
            billingCycleAnchor: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.BillingCycleAnchor? = nil,
            billingThresholds: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.BillingThresholds>? = nil,
            collectionMethod: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.CollectionMethod? = nil,
            defaultPaymentMethod: String? = nil,
            description: Stripe.Change<String>? = nil,
            invoiceSettings: StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.InvoiceSettings? = nil,
            onBehalfOf: Stripe.Change<String>? = nil,
            transferData: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Update.DefaultSettings.TransferData>? = nil
        ) {
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.billingCycleAnchor = billingCycleAnchor
            self.billingThresholds = billingThresholds
            self.collectionMethod = collectionMethod
            self.defaultPaymentMethod = defaultPaymentMethod
            self.description = description
            self.invoiceSettings = invoiceSettings
            self.onBehalfOf = onBehalfOf
            self.transferData = transferData
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update {
    public enum EndBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancel
        case none
        case release
        case renew
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update {
    @Form(keys: .snake)
    public struct PauseSchedules: Hashable, Sendable, Form.Coded {
        public var key: String?
        public var pause: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause?
        public var resume: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume>?

        public init(
            key: String? = nil,
            pause: StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Pause? = nil,
            resume: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Update.PauseSchedules.Resume>? = nil
        ) {
            self.key = key
            self.pause = pause
            self.resume = resume
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update {
    @Form(keys: .snake)
    public struct Phases: Hashable, Sendable, Form.Coded {
        public var items: [StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items]
        public var addInvoiceItems: [StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems]?
        public var applicationFeePercent: Double?
        public var automaticTax: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AutomaticTax?
        public var billingCycleAnchor: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.BillingCycleAnchor?
        public var billingThresholds: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Update.Phases.BillingThresholds>?
        public var collectionMethod: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.CollectionMethod?
        public var defaultPaymentMethod: String?
        public var defaultTaxRates: Stripe.Change<[String]>?
        public var description: Stripe.Change<String>?
        public var discounts: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Discounts]>?
        public var duration: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Duration?
        public var endDate: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.EndDate?
        public var invoiceSettings: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.InvoiceSettings?
        public var metadata: [String: String]?
        public var onBehalfOf: String?
        public var prorationBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.ProrationBehavior?
        public var startDate: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.StartDate?
        public var transferData: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.TransferData?
        public var trial: Bool?
        public var trialEnd: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.TrialEnd?

        public init(
            items: [StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Items],
            addInvoiceItems: [StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AddInvoiceItems]? = nil,
            applicationFeePercent: Double? = nil,
            automaticTax: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.AutomaticTax? = nil,
            billingCycleAnchor: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.BillingCycleAnchor? = nil,
            billingThresholds: Stripe.Change<StripeContracts7.SubscriptionSchedules.Request.Update.Phases.BillingThresholds>? = nil,
            collectionMethod: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.CollectionMethod? = nil,
            defaultPaymentMethod: String? = nil,
            defaultTaxRates: Stripe.Change<[String]>? = nil,
            description: Stripe.Change<String>? = nil,
            discounts: Stripe.Change<[StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Discounts]>? = nil,
            duration: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.Duration? = nil,
            endDate: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.EndDate? = nil,
            invoiceSettings: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.InvoiceSettings? = nil,
            metadata: [String: String]? = nil,
            onBehalfOf: String? = nil,
            prorationBehavior: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.ProrationBehavior? = nil,
            startDate: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.StartDate? = nil,
            transferData: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.TransferData? = nil,
            trial: Bool? = nil,
            trialEnd: StripeContracts7.SubscriptionSchedules.Request.Update.Phases.TrialEnd? = nil
        ) {
            self.items = items
            self.addInvoiceItems = addInvoiceItems
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.billingCycleAnchor = billingCycleAnchor
            self.billingThresholds = billingThresholds
            self.collectionMethod = collectionMethod
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.discounts = discounts
            self.duration = duration
            self.endDate = endDate
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
            self.prorationBehavior = prorationBehavior
            self.startDate = startDate
            self.transferData = transferData
            self.trial = trial
            self.trialEnd = trialEnd
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.Update {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.SubscriptionSchedules.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.SubscriptionSchedules.Request.ReleaseHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.SubscriptionSchedules.Request.ReleaseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
