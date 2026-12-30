public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedWebhookEndpoint: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedWebhookEndpoint.Deleted
        public var id: String
        public let object: Stripe.DeletedWebhookEndpoint.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .webhookEndpoint
        }

        private init(deleted: Stripe.DeletedWebhookEndpoint.Deleted, id: String, object: Stripe.DeletedWebhookEndpoint.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedWebhookEndpoint.Deleted {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Stripe.DeletedWebhookEndpoint.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedWebhookEndpoint {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedWebhookEndpoint {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhookEndpoint = "webhook_endpoint"
    }
}
