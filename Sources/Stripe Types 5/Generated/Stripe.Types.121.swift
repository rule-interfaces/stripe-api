public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceFlowPreference: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.ThreeDSecureStandaloneResourceFlowPreference.TypeValue
        public var challenge: Stripe.ThreeDSecureStandaloneResourceChallengeDetails?
        public var dataShare: Stripe.ThreeDSecureStandaloneResourceDataShareDetails?
        public var frictionless: Stripe.ThreeDSecureStandaloneResourceFrictionlessDetails?

        public init(
            type: Stripe.ThreeDSecureStandaloneResourceFlowPreference.TypeValue,
            challenge: Stripe.ThreeDSecureStandaloneResourceChallengeDetails? = nil,
            dataShare: Stripe.ThreeDSecureStandaloneResourceDataShareDetails? = nil,
            frictionless: Stripe.ThreeDSecureStandaloneResourceFrictionlessDetails? = nil
        ) {
            self.type = type
            self.challenge = challenge
            self.dataShare = dataShare
            self.frictionless = frictionless
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceFlowPreference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "data_share": .dataShare
            case "frictionless": .frictionless
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .dataShare: "data_share"
        case .frictionless: "frictionless"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceFlowPreference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case dataShare
        case frictionless
        case other(String)
    }
}
