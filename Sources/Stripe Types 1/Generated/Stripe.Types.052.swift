public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationEventData: Hashable, Sendable, JSON.Coded {
        public var object: JSON
        public var previousAttributes: JSON?

        public init(object: JSON, previousAttributes: JSON? = nil) {
            self.object = object
            self.previousAttributes = previousAttributes
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationEventRequest: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var idempotencyKey: String?

        public init(id: String? = nil, idempotencyKey: String? = nil) {
            self.id = id
            self.idempotencyKey = idempotencyKey
        }
    }
}
