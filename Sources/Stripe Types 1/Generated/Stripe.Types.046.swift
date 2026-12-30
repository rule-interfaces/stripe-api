public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedApplication: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedApplication.Deleted
        public var id: String
        public let object: Stripe.DeletedApplication.Object
        public var name: String?

        public init(id: String, name: String? = nil) {
            self.id = id
            self.name = name
            self.deleted = .`true`
            self.object = .application
        }

        private init(deleted: Stripe.DeletedApplication.Deleted, id: String, object: Stripe.DeletedApplication.Object, name: String?) {
            self.deleted = deleted
            self.id = id
            self.object = object
            self.name = name
        }
    }
}

extension Stripe.DeletedApplication.Deleted {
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

extension Stripe.DeletedApplication.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedApplication {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedApplication {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case application
    }
}
