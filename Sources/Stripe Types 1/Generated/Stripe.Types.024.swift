public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedProduct: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedProduct.Deleted
        public var id: String
        public let object: Stripe.DeletedProduct.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .product
        }

        private init(deleted: Stripe.DeletedProduct.Deleted, id: String, object: Stripe.DeletedProduct.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedProduct.Deleted {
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

extension Stripe.DeletedProduct.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedProduct {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedProduct {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case product
    }
}
