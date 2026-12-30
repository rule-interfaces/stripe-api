public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountLink: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var expiresAt: Int64
        public let object: Stripe.AccountLink.Object
        public var url: String

        public init(created: Int64, expiresAt: Int64, url: String) {
            self.created = created
            self.expiresAt = expiresAt
            self.url = url
            self.object = .accountLink
        }

        private init(created: Int64, expiresAt: Int64, object: Stripe.AccountLink.Object, url: String) {
            self.created = created
            self.expiresAt = expiresAt
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.AccountLink.Object {
    public var description: String { rawValue }
}

extension Stripe.AccountLink {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountLink = "account_link"
    }
}
