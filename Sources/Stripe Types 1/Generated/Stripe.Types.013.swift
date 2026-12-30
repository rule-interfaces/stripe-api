public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EphemeralKey: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var expires: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.EphemeralKey.Object
        public var secret: String?

        public init(created: Int64, expires: Int64, id: String, livemode: Bool, secret: String? = nil) {
            self.created = created
            self.expires = expires
            self.id = id
            self.livemode = livemode
            self.secret = secret
            self.object = .ephemeralKey
        }

        private init(created: Int64, expires: Int64, id: String, livemode: Bool, object: Stripe.EphemeralKey.Object, secret: String?) {
            self.created = created
            self.expires = expires
            self.id = id
            self.livemode = livemode
            self.object = object
            self.secret = secret
        }
    }
}

extension Stripe.EphemeralKey.Object {
    public var description: String { rawValue }
}

extension Stripe.EphemeralKey {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ephemeralKey = "ephemeral_key"
    }
}
