public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedProductFeature: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedProductFeature.Deleted
        public var id: String
        public let object: Stripe.DeletedProductFeature.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .productFeature
        }

        private init(deleted: Stripe.DeletedProductFeature.Deleted, id: String, object: Stripe.DeletedProductFeature.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedProductFeature.Deleted {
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

extension Stripe.DeletedProductFeature.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedProductFeature {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedProductFeature {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productFeature = "product_feature"
    }
}
