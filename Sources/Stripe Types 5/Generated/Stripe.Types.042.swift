public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address?
        public var carrier: String?
        public var name: String?
        public var phone: String?
        public var trackingNumber: String?

        public init(address: Stripe.Address? = nil, carrier: String? = nil, name: String? = nil, phone: String? = nil, trackingNumber: String? = nil) {
            self.address = address
            self.carrier = carrier
            self.name = name
            self.phone = phone
            self.trackingNumber = trackingNumber
        }
    }
}
