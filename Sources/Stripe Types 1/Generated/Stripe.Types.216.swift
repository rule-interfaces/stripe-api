public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationUserInterventionResolved: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var outcome: Stripe.InsightsResourcesPaymentEvaluationUserInterventionResolved.Outcome?

        public init(key: String, outcome: Stripe.InsightsResourcesPaymentEvaluationUserInterventionResolved.Outcome? = nil) {
            self.key = key
            self.outcome = outcome
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationUserInterventionResolved.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abandoned": .abandoned
            case "failed": .failed
            case "passed": .passed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abandoned: "abandoned"
        case .failed: "failed"
        case .passed: "passed"
        case .other(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationUserInterventionResolved {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abandoned
        case failed
        case passed
        case other(String)
    }
}
