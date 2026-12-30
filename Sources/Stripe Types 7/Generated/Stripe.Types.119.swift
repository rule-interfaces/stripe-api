public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationPaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        public var paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>
        public var billingDetails: Stripe.InsightsResourcesPaymentEvaluationBillingDetails?

        public init(paymentMethod: Stripe.Expandable<Stripe.PaymentMethod>, billingDetails: Stripe.InsightsResourcesPaymentEvaluationBillingDetails? = nil) {
            self.paymentMethod = paymentMethod
            self.billingDetails = billingDetails
        }
    }
}
