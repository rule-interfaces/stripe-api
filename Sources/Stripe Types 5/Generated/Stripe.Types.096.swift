public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationEvent: Hashable, Sendable, JSON.Coded {
        public var occurredAt: Int64
        public var type: Stripe.InsightsResourcesPaymentEvaluationEvent.TypeValue
        public var disputeOpened: Stripe.InsightsResourcesPaymentEvaluationDisputeOpened?
        public var earlyFraudWarningReceived: Stripe.InsightsResourcesPaymentEvaluationEarlyFraudWarningReceived?
        public var refunded: Stripe.InsightsResourcesPaymentEvaluationRefunded?
        public var userInterventionRaised: Stripe.InsightsResourcesPaymentEvaluationUserInterventionRaised?
        public var userInterventionResolved: Stripe.InsightsResourcesPaymentEvaluationUserInterventionResolved?

        public init(
            occurredAt: Int64,
            type: Stripe.InsightsResourcesPaymentEvaluationEvent.TypeValue,
            disputeOpened: Stripe.InsightsResourcesPaymentEvaluationDisputeOpened? = nil,
            earlyFraudWarningReceived: Stripe.InsightsResourcesPaymentEvaluationEarlyFraudWarningReceived? = nil,
            refunded: Stripe.InsightsResourcesPaymentEvaluationRefunded? = nil,
            userInterventionRaised: Stripe.InsightsResourcesPaymentEvaluationUserInterventionRaised? = nil,
            userInterventionResolved: Stripe.InsightsResourcesPaymentEvaluationUserInterventionResolved? = nil
        ) {
            self.occurredAt = occurredAt
            self.type = type
            self.disputeOpened = disputeOpened
            self.earlyFraudWarningReceived = earlyFraudWarningReceived
            self.refunded = refunded
            self.userInterventionRaised = userInterventionRaised
            self.userInterventionResolved = userInterventionResolved
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dispute_opened": .disputeOpened
            case "early_fraud_warning_received": .earlyFraudWarningReceived
            case "refunded": .refunded
            case "user_intervention_raised": .userInterventionRaised
            case "user_intervention_resolved": .userInterventionResolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disputeOpened: "dispute_opened"
        case .earlyFraudWarningReceived: "early_fraud_warning_received"
        case .refunded: "refunded"
        case .userInterventionRaised: "user_intervention_raised"
        case .userInterventionResolved: "user_intervention_resolved"
        case .other(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disputeOpened
        case earlyFraudWarningReceived
        case refunded
        case userInterventionRaised
        case userInterventionResolved
        case other(String)
    }
}
