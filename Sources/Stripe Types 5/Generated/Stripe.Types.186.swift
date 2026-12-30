public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsBillie: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?
        public var companyDetails: Stripe.PaymentFlowsPrivatePaymentMethodsBilliePaymentMethodOptionsResourceCompanyDetails?
        public var reference: String?

        public init(captureMethod: String? = nil, companyDetails: Stripe.PaymentFlowsPrivatePaymentMethodsBilliePaymentMethodOptionsResourceCompanyDetails? = nil, reference: String? = nil) {
            self.captureMethod = captureMethod
            self.companyDetails = companyDetails
            self.reference = reference
        }
    }
}
