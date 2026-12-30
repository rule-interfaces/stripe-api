public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedCoupon: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedCoupon.Deleted
        public var id: String
        public let object: Stripe.DeletedCoupon.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .coupon
        }

        private init(deleted: Stripe.DeletedCoupon.Deleted, id: String, object: Stripe.DeletedCoupon.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedCoupon.Deleted {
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

extension Stripe.DeletedCoupon.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedCoupon {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedCoupon {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case coupon
    }
}
