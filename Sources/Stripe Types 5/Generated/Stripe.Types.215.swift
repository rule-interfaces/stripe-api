public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductRegistrationsResourceCountryOptionsCanada: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TaxProductRegistrationsResourceCountryOptionsCanada.TypeValue
        public var provinceStandard: Stripe.TaxProductRegistrationsResourceCountryOptionsCaProvinceStandard?

        public init(type: Stripe.TaxProductRegistrationsResourceCountryOptionsCanada.TypeValue, provinceStandard: Stripe.TaxProductRegistrationsResourceCountryOptionsCaProvinceStandard? = nil) {
            self.type = type
            self.provinceStandard = provinceStandard
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsCanada.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "province_standard": .provinceStandard
            case "simplified": .simplified
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provinceStandard: "province_standard"
        case .simplified: "simplified"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsCanada {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provinceStandard
        case simplified
        case standard
        case other(String)
    }
}
