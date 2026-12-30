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

extension StripeContracts1.V2.Core {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventDestinations: EventDestinations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts1.V2.Core.EventDestinations.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts1.V2.Core.EventDestinations.Reply.List
            func create(
                _ headers: StripeContracts1.V2.Core.EventDestinations.Request.CreateHeaders,
                _ request: StripeContracts1.V2.Core.EventDestinations.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2CoreEventDestination
            func get(id: String, _ query: StripeContracts1.V2.Core.EventDestinations.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.V2CoreEventDestination
            func update(
                id: String,
                _ headers: StripeContracts1.V2.Core.EventDestinations.Request.UpdateHeaders,
                _ request: StripeContracts1.V2.Core.EventDestinations.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.V2CoreEventDestination
            func delete(id: String, _ headers: StripeContracts1.V2.Core.EventDestinations.Request.DeleteHeaders) async throws(Stripe.Failure) -> Stripe.V2DeletedObject
            func disable(id: String, _ headers: StripeContracts1.V2.Core.EventDestinations.Request.DisableHeaders) async throws(Stripe.Failure) -> Stripe.V2CoreEventDestination
            func enable(id: String, _ headers: StripeContracts1.V2.Core.EventDestinations.Request.EnableHeaders) async throws(Stripe.Failure) -> Stripe.V2CoreEventDestination
            func ping(id: String, _ headers: StripeContracts1.V2.Core.EventDestinations.Request.PingHeaders) async throws(Stripe.Failure) -> Stripe.V2CoreEvent
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations: HTTP.Interface {}

extension StripeContracts1.V2.Core.EventDestinations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/event_destinations"
        HTTP.Query.form(StripeContracts1.V2.Core.EventDestinations.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/event_destinations"
        HTTP.Header.record(StripeContracts1.V2.Core.EventDestinations.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.EventDestinations.Request.Create.self)
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/event_destinations"
        \.id
        HTTP.Query.form(StripeContracts1.V2.Core.EventDestinations.Request.GetQuery.self)
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/event_destinations"
        \.id
        HTTP.Header.record(StripeContracts1.V2.Core.EventDestinations.Request.UpdateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.EventDestinations.Request.Update.self)
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/core/event_destinations"
        \.id
        HTTP.Header.record(StripeContracts1.V2.Core.EventDestinations.Request.DeleteHeaders.self)
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/event_destinations"
        \.id
        "disable"
        HTTP.Header.record(StripeContracts1.V2.Core.EventDestinations.Request.DisableHeaders.self)
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/event_destinations"
        \.id
        "enable"
        HTTP.Header.record(StripeContracts1.V2.Core.EventDestinations.Request.EnableHeaders.self)
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Ping: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/event_destinations"
        \.id
        "ping"
        HTTP.Header.record(StripeContracts1.V2.Core.EventDestinations.Request.PingHeaders.self)
    }
}

extension StripeContracts1.V2.Core.EventDestinations {
    public enum Request {}
}

extension StripeContracts1.V2.Core.EventDestinations.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var include: [String]?
        public var limit: Int64?
        public var page: String?

        public init(include: [String]? = nil, limit: Int64? = nil, page: String? = nil) {
            self.include = include
            self.limit = limit
            self.page = page
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enabledEvents: [String]
        public var eventPayload: StripeContracts1.V2.Core.EventDestinations.Request.Create.EventPayload
        public var name: String
        public var type: StripeContracts1.V2.Core.EventDestinations.Request.Create.TypeValue
        public var amazonEventbridge: StripeContracts1.V2.Core.EventDestinations.Request.Create.AmazonEventbridge?
        public var azureEventGrid: StripeContracts1.V2.Core.EventDestinations.Request.Create.AzureEventGrid?
        public var description: String?
        public var eventsFrom: [String]?
        public var include: [StripeContracts1.V2.Core.EventDestinations.Request.Create.Include]?
        public var metadata: [String: String]?
        public var snapshotApiVersion: String?
        public var status: StripeContracts1.V2.Core.EventDestinations.Request.Create.Status?
        public var webhookEndpoint: StripeContracts1.V2.Core.EventDestinations.Request.Create.WebhookEndpoint?

        public init(
            enabledEvents: [String],
            eventPayload: StripeContracts1.V2.Core.EventDestinations.Request.Create.EventPayload,
            name: String,
            type: StripeContracts1.V2.Core.EventDestinations.Request.Create.TypeValue,
            amazonEventbridge: StripeContracts1.V2.Core.EventDestinations.Request.Create.AmazonEventbridge? = nil,
            azureEventGrid: StripeContracts1.V2.Core.EventDestinations.Request.Create.AzureEventGrid? = nil,
            description: String? = nil,
            eventsFrom: [String]? = nil,
            include: [StripeContracts1.V2.Core.EventDestinations.Request.Create.Include]? = nil,
            metadata: [String: String]? = nil,
            snapshotApiVersion: String? = nil,
            status: StripeContracts1.V2.Core.EventDestinations.Request.Create.Status? = nil,
            webhookEndpoint: StripeContracts1.V2.Core.EventDestinations.Request.Create.WebhookEndpoint? = nil
        ) {
            self.enabledEvents = enabledEvents
            self.eventPayload = eventPayload
            self.name = name
            self.type = type
            self.amazonEventbridge = amazonEventbridge
            self.azureEventGrid = azureEventGrid
            self.description = description
            self.eventsFrom = eventsFrom
            self.include = include
            self.metadata = metadata
            self.snapshotApiVersion = snapshotApiVersion
            self.status = status
            self.webhookEndpoint = webhookEndpoint
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabledEvents: [String]?
        public var include: [String]?
        public var metadata: [String: String]?
        public var name: String?
        public var webhookEndpoint: StripeContracts1.V2.Core.EventDestinations.Request.Update.WebhookEndpoint?

        public init(
            description: String? = nil,
            enabledEvents: [String]? = nil,
            include: [String]? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            webhookEndpoint: StripeContracts1.V2.Core.EventDestinations.Request.Update.WebhookEndpoint? = nil
        ) {
            self.description = description
            self.enabledEvents = enabledEvents
            self.include = include
            self.metadata = metadata
            self.name = name
            self.webhookEndpoint = webhookEndpoint
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request {
    public struct DisableHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request {
    public struct EnableHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request {
    public struct PingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations {
    public enum Reply {}
}

extension StripeContracts1.V2.Core.EventDestinations.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2CoreEventDestination]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2CoreEventDestination], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.Create.EventPayload {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "snapshot": .snapshot
            case "thin": .thin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .snapshot: "snapshot"
        case .thin: "thin"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.Create.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "webhook_endpoint.signing_secret": .webhookEndpointSigningSecret
            case "webhook_endpoint.url": .webhookEndpointUrl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .webhookEndpointSigningSecret: "webhook_endpoint.signing_secret"
        case .webhookEndpointUrl: "webhook_endpoint.url"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amazon_eventbridge": .amazonEventbridge
            case "azure_event_grid": .azureEventGrid
            case "webhook_endpoint": .webhookEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amazonEventbridge: "amazon_eventbridge"
        case .azureEventGrid: "azure_event_grid"
        case .webhookEndpoint: "webhook_endpoint"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonEventbridge: Hashable, Sendable, JSON.Coded {
        public var awsAccountId: String
        public var awsRegion: String

        public init(awsAccountId: String, awsRegion: String) {
            self.awsAccountId = awsAccountId
            self.awsRegion = awsRegion
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureEventGrid: Hashable, Sendable, JSON.Coded {
        public var azureRegion: String
        public var azureResourceGroupName: String
        public var azureSubscriptionId: String

        public init(azureRegion: String, azureResourceGroupName: String, azureSubscriptionId: String) {
            self.azureRegion = azureRegion
            self.azureResourceGroupName = azureResourceGroupName
            self.azureSubscriptionId = azureSubscriptionId
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.Create {
    public enum EventPayload: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case snapshot
        case thin
        case other(String)
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.Create {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case webhookEndpointSigningSecret
        case webhookEndpointUrl
        case other(String)
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amazonEventbridge
        case azureEventGrid
        case webhookEndpoint
        case other(String)
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEndpoint: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEndpoint: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.DeleteHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.DisableHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.DisableHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.EnableHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.EnableHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.PingHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.EventDestinations.Request.PingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
