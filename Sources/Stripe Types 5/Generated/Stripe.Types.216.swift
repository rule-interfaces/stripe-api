public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductRegistrationsResourceCountryOptionsSpain: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TaxProductRegistrationsResourceCountryOptionsSpain.TypeValue
        public var igic: Stripe.TaxProductRegistrationsResourceCountryOptionsIgic?
        public var standard: Stripe.TaxProductRegistrationsResourceCountryOptionsEuStandard?

        public init(
            type: Stripe.TaxProductRegistrationsResourceCountryOptionsSpain.TypeValue,
            igic: Stripe.TaxProductRegistrationsResourceCountryOptionsIgic? = nil,
            standard: Stripe.TaxProductRegistrationsResourceCountryOptionsEuStandard? = nil
        ) {
            self.type = type
            self.igic = igic
            self.standard = standard
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsSpain.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "igic": .igic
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
        case .igic: "igic"
        case .ioss: "ioss"
        case .ossNonUnion: "oss_non_union"
        case .ossUnion: "oss_union"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsSpain {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case igic
        case ioss
        case ossNonUnion
        case ossUnion
        case standard
        case other(String)
    }
}
