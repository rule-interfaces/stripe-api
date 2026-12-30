public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChargeOutcome: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var adviceCode: Stripe.ChargeOutcome.AdviceCode?
        public var networkAdviceCode: String?
        public var networkDeclineCode: String?
        public var networkStatus: String?
        public var reason: String?
        public var riskLevel: String?
        public var riskScore: Int64?
        public var rule: Stripe.Expandable<Stripe.RadarRule>?
        public var sellerMessage: String?

        public init(
            type: String,
            adviceCode: Stripe.ChargeOutcome.AdviceCode? = nil,
            networkAdviceCode: String? = nil,
            networkDeclineCode: String? = nil,
            networkStatus: String? = nil,
            reason: String? = nil,
            riskLevel: String? = nil,
            riskScore: Int64? = nil,
            rule: Stripe.Expandable<Stripe.RadarRule>? = nil,
            sellerMessage: String? = nil
        ) {
            self.type = type
            self.adviceCode = adviceCode
            self.networkAdviceCode = networkAdviceCode
            self.networkDeclineCode = networkDeclineCode
            self.networkStatus = networkStatus
            self.reason = reason
            self.riskLevel = riskLevel
            self.riskScore = riskScore
            self.rule = rule
            self.sellerMessage = sellerMessage
        }
    }
}

extension Stripe.ChargeOutcome.AdviceCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "confirm_card_data": .confirmCardData
            case "do_not_try_again": .doNotTryAgain
            case "try_again_later": .tryAgainLater
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirmCardData: "confirm_card_data"
        case .doNotTryAgain: "do_not_try_again"
        case .tryAgainLater: "try_again_later"
        case .other(let value): value
        }
    }
}

extension Stripe.ChargeOutcome {
    public enum AdviceCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirmCardData
        case doNotTryAgain
        case tryAgainLater
        case other(String)
    }
}
