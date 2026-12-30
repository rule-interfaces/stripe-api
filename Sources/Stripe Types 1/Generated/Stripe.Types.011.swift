public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedCustomer: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedCustomer.Deleted
        public var id: String
        public let object: Stripe.DeletedCustomer.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .customer
        }

        private init(deleted: Stripe.DeletedCustomer.Deleted, id: String, object: Stripe.DeletedCustomer.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedCustomer.Deleted {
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

extension Stripe.DeletedCustomer.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedCustomer {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedCustomer {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customer
    }
}
