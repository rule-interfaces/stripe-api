public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationMoneyMovementDetails: Hashable, Sendable, JSON.Coded {
        public let moneyMovementType: Stripe.InsightsResourcesPaymentEvaluationMoneyMovementDetails.MoneyMovementType
        public var card: Stripe.InsightsResourcesPaymentEvaluationMoneyMovementCard?

        public init(card: Stripe.InsightsResourcesPaymentEvaluationMoneyMovementCard? = nil) {
            self.card = card
            self.moneyMovementType = .card
        }

        private init(moneyMovementType: Stripe.InsightsResourcesPaymentEvaluationMoneyMovementDetails.MoneyMovementType, card: Stripe.InsightsResourcesPaymentEvaluationMoneyMovementCard?) {
            self.moneyMovementType = moneyMovementType
            self.card = card
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationMoneyMovementDetails.MoneyMovementType {
    public var description: String { rawValue }
}

extension Stripe.InsightsResourcesPaymentEvaluationMoneyMovementDetails {
    public enum MoneyMovementType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case card
    }
}
