public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductRegistrationsResourceCountryOptionsUsStateSalesTaxElection: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.TaxProductRegistrationsResourceCountryOptionsUsStateSalesTaxElection.TypeValue
        public var jurisdiction: String?

        public init(type: Stripe.TaxProductRegistrationsResourceCountryOptionsUsStateSalesTaxElection.TypeValue, jurisdiction: String? = nil) {
            self.type = type
            self.jurisdiction = jurisdiction
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsUsStateSalesTaxElection.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local_use_tax": .localUseTax
            case "simplified_sellers_use_tax": .simplifiedSellersUseTax
            case "single_local_use_tax": .singleLocalUseTax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .localUseTax: "local_use_tax"
        case .simplifiedSellersUseTax: "simplified_sellers_use_tax"
        case .singleLocalUseTax: "single_local_use_tax"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsUsStateSalesTaxElection {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case localUseTax
        case simplifiedSellersUseTax
        case singleLocalUseTax
        case other(String)
    }
}
