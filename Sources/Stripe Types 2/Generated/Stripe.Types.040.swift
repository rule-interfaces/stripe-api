public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceTypeThreeDSecure: Hashable, Sendable, JSON.Coded {
        public var addressLine1Check: String?
        public var addressZipCheck: String?
        public var authenticated: Bool?
        public var brand: String?
        public var card: String?
        public var country: String?
        public var customer: String?
        public var cvcCheck: String?
        public var dynamicLast4: String?
        public var expMonth: Int64?
        public var expYear: Int64?
        public var fingerprint: String?
        public var funding: String?
        public var last4: String?
        public var name: String?
        public var threeDSecure: String?
        public var tokenizationMethod: String?

        public init(
            addressLine1Check: String? = nil,
            addressZipCheck: String? = nil,
            authenticated: Bool? = nil,
            brand: String? = nil,
            card: String? = nil,
            country: String? = nil,
            customer: String? = nil,
            cvcCheck: String? = nil,
            dynamicLast4: String? = nil,
            expMonth: Int64? = nil,
            expYear: Int64? = nil,
            fingerprint: String? = nil,
            funding: String? = nil,
            last4: String? = nil,
            name: String? = nil,
            threeDSecure: String? = nil,
            tokenizationMethod: String? = nil
        ) {
            self.addressLine1Check = addressLine1Check
            self.addressZipCheck = addressZipCheck
            self.authenticated = authenticated
            self.brand = brand
            self.card = card
            self.country = country
            self.customer = customer
            self.cvcCheck = cvcCheck
            self.dynamicLast4 = dynamicLast4
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.funding = funding
            self.last4 = last4
            self.name = name
            self.threeDSecure = threeDSecure
            self.tokenizationMethod = tokenizationMethod
        }
    }
}
