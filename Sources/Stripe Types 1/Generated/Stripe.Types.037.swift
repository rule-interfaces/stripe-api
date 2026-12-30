public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedCard: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedCard.Deleted
        public var id: String
        public let object: Stripe.DeletedCard.Object
        public var currency: String?

        public init(id: String, currency: String? = nil) {
            self.id = id
            self.currency = currency
            self.deleted = .`true`
            self.object = .card
        }

        private init(deleted: Stripe.DeletedCard.Deleted, id: String, object: Stripe.DeletedCard.Object, currency: String?) {
            self.deleted = deleted
            self.id = id
            self.object = object
            self.currency = currency
        }
    }
}

extension Stripe.DeletedCard.Deleted {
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

extension Stripe.DeletedCard.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedCard {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedCard {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case card
    }
}
