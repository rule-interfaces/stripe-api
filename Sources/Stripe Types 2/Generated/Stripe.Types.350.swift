public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductRegistrationsResourceCountryOptionsEuStandard: Hashable, Sendable, JSON.Coded {
        public var placeOfSupplyScheme: Stripe.TaxProductRegistrationsResourceCountryOptionsEuStandard.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: Stripe.TaxProductRegistrationsResourceCountryOptionsEuStandard.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsEuStandard.PlaceOfSupplyScheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound_goods": .inboundGoods
            case "small_seller": .smallSeller
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inboundGoods: "inbound_goods"
        case .smallSeller: "small_seller"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsEuStandard {
    public enum PlaceOfSupplyScheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inboundGoods
        case smallSeller
        case standard
        case other(String)
    }
}
