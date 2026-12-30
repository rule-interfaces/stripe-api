public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationUserInterventionRaised: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: Stripe.InsightsResourcesPaymentEvaluationUserInterventionRaised.TypeValue
        public var custom: Stripe.InsightsResourcesPaymentEvaluationUserInterventionRaisedCustom?

        public init(
            key: String,
            type: Stripe.InsightsResourcesPaymentEvaluationUserInterventionRaised.TypeValue,
            custom: Stripe.InsightsResourcesPaymentEvaluationUserInterventionRaisedCustom? = nil
        ) {
            self.key = key
            self.type = type
            self.custom = custom
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationUserInterventionRaised.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "3ds": ._3Ds
            case "captcha": .captcha
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._3Ds: "3ds"
        case .captcha: "captcha"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Stripe.InsightsResourcesPaymentEvaluationUserInterventionRaised {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _3Ds
        case captcha
        case custom
        case other(String)
    }
}
