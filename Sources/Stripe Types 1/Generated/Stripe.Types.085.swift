public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedPrice: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedPrice.Deleted
        public var id: String
        public let object: Stripe.DeletedPrice.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .price
        }

        private init(deleted: Stripe.DeletedPrice.Deleted, id: String, object: Stripe.DeletedPrice.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedPrice.Deleted {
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

extension Stripe.DeletedPrice.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedPrice {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedPrice {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case price
    }
}
