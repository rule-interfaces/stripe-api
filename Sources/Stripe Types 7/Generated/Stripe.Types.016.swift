public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSession: Hashable, Sendable, JSON.Coded {
        public var clientSecret: String
        public var created: Int64
        public var customer: Stripe.Expandable<Stripe.Customer>
        public var expiresAt: Int64
        public var livemode: Bool
        public let object: Stripe.CustomerSession.Object
        public var components: Stripe.CustomerSessionResourceComponents?
        public var customerAccount: String?

        public init(
            clientSecret: String,
            created: Int64,
            customer: Stripe.Expandable<Stripe.Customer>,
            expiresAt: Int64,
            livemode: Bool,
            components: Stripe.CustomerSessionResourceComponents? = nil,
            customerAccount: String? = nil
        ) {
            self.clientSecret = clientSecret
            self.created = created
            self.customer = customer
            self.expiresAt = expiresAt
            self.livemode = livemode
            self.components = components
            self.customerAccount = customerAccount
            self.object = .customerSession
        }

        private init(
            clientSecret: String,
            created: Int64,
            customer: Stripe.Expandable<Stripe.Customer>,
            expiresAt: Int64,
            livemode: Bool,
            object: Stripe.CustomerSession.Object,
            components: Stripe.CustomerSessionResourceComponents?,
            customerAccount: String?
        ) {
            self.clientSecret = clientSecret
            self.created = created
            self.customer = customer
            self.expiresAt = expiresAt
            self.livemode = livemode
            self.object = object
            self.components = components
            self.customerAccount = customerAccount
        }
    }
}

extension Stripe.CustomerSession.Object {
    public var description: String { rawValue }
}

extension Stripe.CustomerSession {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customerSession = "customer_session"
    }
}
