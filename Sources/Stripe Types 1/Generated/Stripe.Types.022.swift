public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedPlan: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedPlan.Deleted
        public var id: String
        public let object: Stripe.DeletedPlan.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .plan
        }

        private init(deleted: Stripe.DeletedPlan.Deleted, id: String, object: Stripe.DeletedPlan.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedPlan.Deleted {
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

extension Stripe.DeletedPlan.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedPlan {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedPlan {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case plan
    }
}
