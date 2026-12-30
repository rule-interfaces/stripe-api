public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSubscriptionItem: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedSubscriptionItem.Deleted
        public var id: String
        public let object: Stripe.DeletedSubscriptionItem.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .subscriptionItem
        }

        private init(deleted: Stripe.DeletedSubscriptionItem.Deleted, id: String, object: Stripe.DeletedSubscriptionItem.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedSubscriptionItem.Deleted {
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

extension Stripe.DeletedSubscriptionItem.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedSubscriptionItem {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedSubscriptionItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscriptionItem = "subscription_item"
    }
}
