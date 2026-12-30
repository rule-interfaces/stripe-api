public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationSignals: Hashable, Sendable, JSON.Coded {
        public var fraudulentPayment: Stripe.InsightsResourcesPaymentEvaluationSignalV2
        public var bot: Stripe.InsightsResourcesPaymentEvaluationSignalV2?
        public var cardTesting: Stripe.InsightsResourcesPaymentEvaluationSignalV2?
        public var earlyFraudWarning: Stripe.InsightsResourcesPaymentEvaluationSignalV2?
        public var fraudulentDispute: Stripe.InsightsResourcesPaymentEvaluationSignalV2?

        public init(
            fraudulentPayment: Stripe.InsightsResourcesPaymentEvaluationSignalV2,
            bot: Stripe.InsightsResourcesPaymentEvaluationSignalV2? = nil,
            cardTesting: Stripe.InsightsResourcesPaymentEvaluationSignalV2? = nil,
            earlyFraudWarning: Stripe.InsightsResourcesPaymentEvaluationSignalV2? = nil,
            fraudulentDispute: Stripe.InsightsResourcesPaymentEvaluationSignalV2? = nil
        ) {
            self.fraudulentPayment = fraudulentPayment
            self.bot = bot
            self.cardTesting = cardTesting
            self.earlyFraudWarning = earlyFraudWarning
            self.fraudulentDispute = fraudulentDispute
        }
    }
}
