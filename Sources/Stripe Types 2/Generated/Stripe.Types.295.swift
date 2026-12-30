public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceDataShareDetails: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.ThreeDSecureStandaloneResourceDataShareDetails.TypeValue

        public init(type: Stripe.ThreeDSecureStandaloneResourceDataShareDetails.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceDataShareDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ds_specific": .dsSpecific
            case "emv_standard": .emvStandard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dsSpecific: "ds_specific"
        case .emvStandard: "emv_standard"
        case .other(let value): value
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceDataShareDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dsSpecific
        case emvStandard
        case other(String)
    }
}
