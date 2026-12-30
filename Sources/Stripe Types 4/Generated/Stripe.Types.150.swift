public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeVisaCompellingEvidence3PriorUndisputedTransaction: Hashable, Sendable, JSON.Coded {
        public var charge: String
        public var customerAccountId: String?
        public var customerDeviceFingerprint: String?
        public var customerDeviceId: String?
        public var customerEmailAddress: String?
        public var customerPurchaseIp: String?
        public var productDescription: String?
        public var shippingAddress: Stripe.DisputeTransactionShippingAddress?

        public init(
            charge: String,
            customerAccountId: String? = nil,
            customerDeviceFingerprint: String? = nil,
            customerDeviceId: String? = nil,
            customerEmailAddress: String? = nil,
            customerPurchaseIp: String? = nil,
            productDescription: String? = nil,
            shippingAddress: Stripe.DisputeTransactionShippingAddress? = nil
        ) {
            self.charge = charge
            self.customerAccountId = customerAccountId
            self.customerDeviceFingerprint = customerDeviceFingerprint
            self.customerDeviceId = customerDeviceId
            self.customerEmailAddress = customerEmailAddress
            self.customerPurchaseIp = customerPurchaseIp
            self.productDescription = productDescription
            self.shippingAddress = shippingAddress
        }
    }
}
