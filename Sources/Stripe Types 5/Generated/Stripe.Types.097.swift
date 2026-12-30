public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationOutcome: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.InsightsResourcesPaymentEvaluationOutcome.TypeValue
        public var merchantBlocked: Stripe.InsightsResourcesPaymentEvaluationMerchantBlocked?
        public var paymentIntentId: String?
        public var rejected: Stripe.InsightsResourcesPaymentEvaluationRejected?
        public var succeeded: Stripe.InsightsResourcesPaymentEvaluationSucceeded?

        public init(
            type: Stripe.InsightsResourcesPaymentEvaluationOutcome.TypeValue,
            merchantBlocked: Stripe.InsightsResourcesPaymentEvaluationMerchantBlocked? = nil,
            paymentIntentId: String? = nil,
            rejected: Stripe.InsightsResourcesPaymentEvaluationRejected? = nil,
            succeeded: Stripe.InsightsResourcesPaymentEvaluationSucceeded? = nil
        ) {
            self.type = type
            self.merchantBlocked = merchantBlocked
            self.paymentIntentId = paymentIntentId
            self.rejected = rejected
            self.succeeded = succeeded
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationOutcome.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "merchant_blocked": .merchantBlocked
            case "rejected": .rejected
            case "rerouted": .rerouted
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .merchantBlocked: "merchant_blocked"
        case .rejected: "rejected"
        case .rerouted: "rerouted"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationOutcome {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case merchantBlocked
        case rejected
        case rerouted
        case succeeded
        case other(String)
    }
}
