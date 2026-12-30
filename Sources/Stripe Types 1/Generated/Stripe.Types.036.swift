public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedBankAccount: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedBankAccount.Deleted
        public var id: String
        public let object: Stripe.DeletedBankAccount.Object
        public var currency: String?

        public init(id: String, currency: String? = nil) {
            self.id = id
            self.currency = currency
            self.deleted = .`true`
            self.object = .bankAccount
        }

        private init(deleted: Stripe.DeletedBankAccount.Deleted, id: String, object: Stripe.DeletedBankAccount.Object, currency: String?) {
            self.deleted = deleted
            self.id = id
            self.object = object
            self.currency = currency
        }
    }
}

extension Stripe.DeletedBankAccount.Deleted {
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

extension Stripe.DeletedBankAccount.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedBankAccount {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedBankAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bankAccount = "bank_account"
    }
}
