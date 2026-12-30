public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationMerchantBlocked: Hashable, Sendable, JSON.Coded {
        public var reason: Stripe.InsightsResourcesPaymentEvaluationMerchantBlocked.Reason

        public init(reason: Stripe.InsightsResourcesPaymentEvaluationMerchantBlocked.Reason) {
            self.reason = reason
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationMerchantBlocked.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authentication_required": .authenticationRequired
            case "blocked_for_fraud": .blockedForFraud
            case "invalid_payment": .invalidPayment
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticationRequired: "authentication_required"
        case .blockedForFraud: "blocked_for_fraud"
        case .invalidPayment: "invalid_payment"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationMerchantBlocked {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticationRequired
        case blockedForFraud
        case invalidPayment
        case other
        case otherValue(String)
    }
}
