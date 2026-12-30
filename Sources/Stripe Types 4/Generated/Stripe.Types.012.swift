public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var data: Stripe.NotificationEventData
        public var id: String
        public var livemode: Bool
        public let object: Stripe.Event.Object
        public var pendingWebhooks: Int64
        public var type: String
        public var account: String?
        public var apiVersion: String?
        public var context: String?
        public var request: Stripe.NotificationEventRequest?

        public init(
            created: Int64,
            data: Stripe.NotificationEventData,
            id: String,
            livemode: Bool,
            pendingWebhooks: Int64,
            type: String,
            account: String? = nil,
            apiVersion: String? = nil,
            context: String? = nil,
            request: Stripe.NotificationEventRequest? = nil
        ) {
            self.created = created
            self.data = data
            self.id = id
            self.livemode = livemode
            self.pendingWebhooks = pendingWebhooks
            self.type = type
            self.account = account
            self.apiVersion = apiVersion
            self.context = context
            self.request = request
            self.object = .event
        }

        private init(
            created: Int64,
            data: Stripe.NotificationEventData,
            id: String,
            livemode: Bool,
            object: Stripe.Event.Object,
            pendingWebhooks: Int64,
            type: String,
            account: String?,
            apiVersion: String?,
            context: String?,
            request: Stripe.NotificationEventRequest?
        ) {
            self.created = created
            self.data = data
            self.id = id
            self.livemode = livemode
            self.object = object
            self.pendingWebhooks = pendingWebhooks
            self.type = type
            self.account = account
            self.apiVersion = apiVersion
            self.context = context
            self.request = request
        }
    }
}

extension Stripe.Event.Object {
    public var description: String { rawValue }
}

extension Stripe.Event {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}
