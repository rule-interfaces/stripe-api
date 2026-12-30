public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedApplePayDomain: Hashable, Sendable, JSON.Coded {
        public let deleted: Stripe.DeletedApplePayDomain.Deleted
        public var id: String
        public let object: Stripe.DeletedApplePayDomain.Object

        public init(id: String) {
            self.id = id
            self.deleted = .`true`
            self.object = .applePayDomain
        }

        private init(deleted: Stripe.DeletedApplePayDomain.Deleted, id: String, object: Stripe.DeletedApplePayDomain.Object) {
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension Stripe.DeletedApplePayDomain.Deleted {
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

extension Stripe.DeletedApplePayDomain.Object {
    public var description: String { rawValue }
}

extension Stripe.DeletedApplePayDomain {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Stripe.DeletedApplePayDomain {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applePayDomain = "apple_pay_domain"
    }
}
