public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductRegistrationsResourceCountryOptionsEurope: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope.TypeValue
        public var standard: Stripe.TaxProductRegistrationsResourceCountryOptionsEuStandard?

        public init(type: Stripe.TaxProductRegistrationsResourceCountryOptionsEurope.TypeValue, standard: Stripe.TaxProductRegistrationsResourceCountryOptionsEuStandard? = nil) {
            self.type = type
            self.standard = standard
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsEurope.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ioss": .ioss
            case "oss_non_union": .ossNonUnion
            case "oss_union": .ossUnion
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ioss: "ioss"
        case .ossNonUnion: "oss_non_union"
        case .ossUnion: "oss_union"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsEurope {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ioss
        case ossNonUnion
        case ossUnion
        case standard
        case other(String)
    }
}
