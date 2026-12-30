public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandatePaypal: Hashable, Sendable, JSON.Coded {
        public var billingAgreementId: String?
        public var payerId: String?

        public init(billingAgreementId: String? = nil, payerId: String? = nil) {
            self.billingAgreementId = billingAgreementId
            self.payerId = payerId
        }
    }
}
