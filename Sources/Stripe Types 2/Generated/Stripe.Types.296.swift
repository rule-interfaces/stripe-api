public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceFrictionlessDetails: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.ThreeDSecureStandaloneResourceFrictionlessDetails.TypeValue

        public init(type: Stripe.ThreeDSecureStandaloneResourceFrictionlessDetails.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceFrictionlessDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low_risk": .lowRisk
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lowRisk: "low_risk"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceFrictionlessDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lowRisk
        case none
        case other(String)
    }
}
