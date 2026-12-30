public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplePayDomain: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var domainName: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.ApplePayDomain.Object

        public init(created: Int64, domainName: String, id: String, livemode: Bool) {
            self.created = created
            self.domainName = domainName
            self.id = id
            self.livemode = livemode
            self.object = .applePayDomain
        }

        private init(created: Int64, domainName: String, id: String, livemode: Bool, object: Stripe.ApplePayDomain.Object) {
            self.created = created
            self.domainName = domainName
            self.id = id
            self.livemode = livemode
            self.object = object
        }
    }
}

extension Stripe.ApplePayDomain.Object {
    public var description: String { rawValue }
}

extension Stripe.ApplePayDomain {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applePayDomain = "apple_pay_domain"
    }
}
