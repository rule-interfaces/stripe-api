public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSession: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var clientSecret: String
        public var components: Stripe.ConnectEmbeddedAccountSessionCreateComponents
        public var expiresAt: Int64
        public var livemode: Bool
        public let object: Stripe.AccountSession.Object

        @inline(never)
        public init(account: String, clientSecret: String, components: Stripe.ConnectEmbeddedAccountSessionCreateComponents, expiresAt: Int64, livemode: Bool) {
            self.account = account
            self.clientSecret = clientSecret
            self.components = components
            self.expiresAt = expiresAt
            self.livemode = livemode
            self.object = .accountSession
        }

        private init(account: String, clientSecret: String, components: Stripe.ConnectEmbeddedAccountSessionCreateComponents, expiresAt: Int64, livemode: Bool, object: Stripe.AccountSession.Object) {
            self.account = account
            self.clientSecret = clientSecret
            self.components = components
            self.expiresAt = expiresAt
            self.livemode = livemode
            self.object = object
        }
    }
}

extension Stripe.AccountSession.Object {
    public var description: String { rawValue }
}

extension Stripe.AccountSession {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountSession = "account_session"
    }
}
