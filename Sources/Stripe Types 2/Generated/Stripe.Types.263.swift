public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentPaymentMethodOptionsPaypal: Hashable, Sendable, JSON.Coded {
        public var billingAgreementId: String?

        public init(billingAgreementId: String? = nil) {
            self.billingAgreementId = billingAgreementId
        }
    }
}
