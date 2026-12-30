public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceChallengeDetails: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.ThreeDSecureStandaloneResourceChallengeDetails.TypeValue

        public init(type: Stripe.ThreeDSecureStandaloneResourceChallengeDetails.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceChallengeDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mandated": .mandated
            case "preferred": .preferred
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mandated: "mandated"
        case .preferred: "preferred"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceChallengeDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mandated
        case preferred
        case other(String)
    }
}
