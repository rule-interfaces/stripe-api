public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedInvoiceitem: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedInvoiceitem.Deleted
        public var id: String
        public let object: Stripe.DeletedInvoiceitem.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .invoiceitem
        }

        private init(deleted: Stripe.DeletedInvoiceitem.Deleted, id: String, object: Stripe.DeletedInvoiceitem.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedInvoiceitem.Deleted {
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

extension Stripe.DeletedInvoiceitem.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedInvoiceitem {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedInvoiceitem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invoiceitem
    }
}
