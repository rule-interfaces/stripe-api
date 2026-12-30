public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsSecret: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public var name: String
        public let object: Stripe.AppsSecret.Object
        public var scope: Stripe.SecretServiceResourceScope
        public var deleted: Bool?
        public var expiresAt: Int64?
        public var payload: String?

        public init(created: Int64, id: String, livemode: Bool, name: String, scope: Stripe.SecretServiceResourceScope, deleted: Bool? = nil, expiresAt: Int64? = nil, payload: String? = nil) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.name = name
            self.scope = scope
            self.deleted = deleted
            self.expiresAt = expiresAt
            self.payload = payload
            self.object = .appsSecret
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            name: String,
            object: Stripe.AppsSecret.Object,
            scope: Stripe.SecretServiceResourceScope,
            deleted: Bool?,
            expiresAt: Int64?,
            payload: String?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.name = name
            self.object = object
            self.scope = scope
            self.deleted = deleted
            self.expiresAt = expiresAt
            self.payload = payload
        }
    }
}

extension Stripe.AppsSecret.Object {
    public var description: String { rawValue }
}

extension Stripe.AppsSecret {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appsSecret = "apps.secret"
    }
}
