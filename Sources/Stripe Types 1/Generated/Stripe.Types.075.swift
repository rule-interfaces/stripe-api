public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardFraudWarning: Hashable, Sendable, JSON.Coded {
        public var startedAt: Int64?
        public var type: Stripe.IssuingCardFraudWarning.TypeValue?

        public init(startedAt: Int64? = nil, type: Stripe.IssuingCardFraudWarning.TypeValue? = nil) {
            self.startedAt = startedAt
            self.type = type
        }
    }
}

extension Stripe.IssuingCardFraudWarning.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card_testing_exposure": .cardTestingExposure
            case "fraud_dispute_filed": .fraudDisputeFiled
            case "third_party_reported": .thirdPartyReported
            case "user_indicated_fraud": .userIndicatedFraud
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardTestingExposure: "card_testing_exposure"
        case .fraudDisputeFiled: "fraud_dispute_filed"
        case .thirdPartyReported: "third_party_reported"
        case .userIndicatedFraud: "user_indicated_fraud"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardFraudWarning {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardTestingExposure
        case fraudDisputeFiled
        case thirdPartyReported
        case userIndicatedFraud
        case other(String)
    }
}
