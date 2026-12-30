public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedInvoice: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedInvoice.Deleted
        public var id: String
        public let object: Stripe.DeletedInvoice.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .invoice
        }

        private init(deleted: Stripe.DeletedInvoice.Deleted, id: String, object: Stripe.DeletedInvoice.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedInvoice.Deleted {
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

extension Stripe.DeletedInvoice.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedInvoice {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedInvoice {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invoice
    }
}
