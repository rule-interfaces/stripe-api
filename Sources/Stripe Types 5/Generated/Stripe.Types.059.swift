public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceOwner: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address?
        public var email: String?
        public var name: String?
        public var phone: String?
        public var verifiedAddress: Stripe.Address?
        public var verifiedEmail: String?
        public var verifiedName: String?
        public var verifiedPhone: String?

        public init(
            address: Stripe.Address? = nil,
            email: String? = nil,
            name: String? = nil,
            phone: String? = nil,
            verifiedAddress: Stripe.Address? = nil,
            verifiedEmail: String? = nil,
            verifiedName: String? = nil,
            verifiedPhone: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
            self.verifiedAddress = verifiedAddress
            self.verifiedEmail = verifiedEmail
            self.verifiedName = verifiedName
            self.verifiedPhone = verifiedPhone
        }
    }
}
