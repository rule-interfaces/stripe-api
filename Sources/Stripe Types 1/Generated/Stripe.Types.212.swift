public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationNameVerification: Hashable, Sendable, JSON.Coded {
        public var outcome: Stripe.InsightsResourcesPaymentEvaluationNameVerification.Outcome

        public init(outcome: Stripe.InsightsResourcesPaymentEvaluationNameVerification.Outcome) {
            self.outcome = outcome
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationNameVerification.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail": .fail
            case "not_provided": .notProvided
            case "partial_match": .partialMatch
            case "pass": .pass
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "fail"
        case .notProvided: "not_provided"
        case .partialMatch: "partial_match"
        case .pass: "pass"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationNameVerification {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case notProvided
        case partialMatch
        case pass
        case unavailable
        case other(String)
    }
}
