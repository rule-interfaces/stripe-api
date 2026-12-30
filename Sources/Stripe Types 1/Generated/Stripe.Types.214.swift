public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationEarlyFraudWarningReceived: Hashable, Sendable, JSON.Coded {
        public var fraudType: Stripe.InsightsResourcesPaymentEvaluationEarlyFraudWarningReceived.FraudType

        public init(fraudType: Stripe.InsightsResourcesPaymentEvaluationEarlyFraudWarningReceived.FraudType) {
            self.fraudType = fraudType
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationEarlyFraudWarningReceived.FraudType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "made_with_lost_card": .madeWithLostCard
            case "made_with_stolen_card": .madeWithStolenCard
            case "other": .other
            case "unauthorized_use_of_card": .unauthorizedUseOfCard
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .madeWithLostCard: "made_with_lost_card"
        case .madeWithStolenCard: "made_with_stolen_card"
        case .other: "other"
        case .unauthorizedUseOfCard: "unauthorized_use_of_card"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationEarlyFraudWarningReceived {
    public enum FraudType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case madeWithLostCard
        case madeWithStolenCard
        case other
        case unauthorizedUseOfCard
        case otherValue(String)
    }
}
