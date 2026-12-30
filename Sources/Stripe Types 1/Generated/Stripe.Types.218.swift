public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationSignalV2: Hashable, Sendable, JSON.Coded {
        public var evaluatedAt: Int64
        public var riskLevel: Stripe.InsightsResourcesPaymentEvaluationSignalV2.RiskLevel
        public var score: Double?

        public init(evaluatedAt: Int64, riskLevel: Stripe.InsightsResourcesPaymentEvaluationSignalV2.RiskLevel, score: Double? = nil) {
            self.evaluatedAt = evaluatedAt
            self.riskLevel = riskLevel
            self.score = score
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationSignalV2.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elevated": .elevated
            case "highest": .highest
            case "low": .low
            case "normal": .normal
            case "not_assessed": .notAssessed
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elevated: "elevated"
        case .highest: "highest"
        case .low: "low"
        case .normal: "normal"
        case .notAssessed: "not_assessed"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationSignalV2 {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevated
        case highest
        case low
        case normal
        case notAssessed
        case unknown
        case other(String)
    }
}
