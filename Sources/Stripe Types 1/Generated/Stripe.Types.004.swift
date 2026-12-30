public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginLink: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public let object: Stripe.LoginLink.Object
        public var url: String

        public init(created: Int64, url: String) {
            self.created = created
            self.url = url
            self.object = .loginLink
        }

        private init(created: Int64, object: Stripe.LoginLink.Object, url: String) {
            self.created = created
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.LoginLink.Object {
    public var description: String { rawValue }
}

extension Stripe.LoginLink {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loginLink = "login_link"
    }
}
