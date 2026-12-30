public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationSucceeded: Hashable, Sendable, JSON.Coded {
        public var card: Stripe.InsightsResourcesPaymentEvaluationSucceededCard?

        public init(card: Stripe.InsightsResourcesPaymentEvaluationSucceededCard? = nil) {
            self.card = card
        }
    }
}
