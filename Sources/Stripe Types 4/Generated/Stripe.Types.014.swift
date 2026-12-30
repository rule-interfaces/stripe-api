public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEndpoint: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var enabledEvents: [String]
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.WebhookEndpoint.Object
        public var status: String
        public var url: String
        public var apiVersion: String?
        public var application: String?
        public var description: String?
        public var secret: String?

        public init(
            created: Int64,
            enabledEvents: [String],
            id: String,
            livemode: Bool,
            metadata: [String: String],
            status: String,
            url: String,
            apiVersion: String? = nil,
            application: String? = nil,
            description: String? = nil,
            secret: String? = nil
        ) {
            self.created = created
            self.enabledEvents = enabledEvents
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.status = status
            self.url = url
            self.apiVersion = apiVersion
            self.application = application
            self.description = description
            self.secret = secret
            self.object = .webhookEndpoint
        }

        private init(
            created: Int64,
            enabledEvents: [String],
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.WebhookEndpoint.Object,
            status: String,
            url: String,
            apiVersion: String?,
            application: String?,
            description: String?,
            secret: String?
        ) {
            self.created = created
            self.enabledEvents = enabledEvents
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.status = status
            self.url = url
            self.apiVersion = apiVersion
            self.application = application
            self.description = description
            self.secret = secret
        }
    }
}

extension Stripe.WebhookEndpoint.Object {
    public var description: String { rawValue }
}

extension Stripe.WebhookEndpoint {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhookEndpoint = "webhook_endpoint"
    }
}
