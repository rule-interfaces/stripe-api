public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionCollectedInformation: Hashable, Sendable, JSON.Coded {
        public var businessName: String?
        public var individualName: String?
        public var shippingDetails: Stripe.PaymentPagesCheckoutSessionCheckoutAddressDetails?

        public init(businessName: String? = nil, individualName: String? = nil, shippingDetails: Stripe.PaymentPagesCheckoutSessionCheckoutAddressDetails? = nil) {
            self.businessName = businessName
            self.individualName = individualName
            self.shippingDetails = shippingDetails
        }
    }
}
