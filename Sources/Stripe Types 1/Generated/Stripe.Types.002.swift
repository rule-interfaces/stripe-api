public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedPerson: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedPerson.Deleted
        public var id: String
        public let object: Stripe.DeletedPerson.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .person
        }

        private init(deleted: Stripe.DeletedPerson.Deleted, id: String, object: Stripe.DeletedPerson.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedPerson.Deleted {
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

extension Stripe.DeletedPerson.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedPerson {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedPerson {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case person
    }
}
