public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductRegistrationsResourceCountryOptionsIgic: Hashable, Sendable, JSON.Coded {
        public var placeOfSupplyScheme: Stripe.TaxProductRegistrationsResourceCountryOptionsIgic.PlaceOfSupplyScheme

        public init(placeOfSupplyScheme: Stripe.TaxProductRegistrationsResourceCountryOptionsIgic.PlaceOfSupplyScheme) {
            self.placeOfSupplyScheme = placeOfSupplyScheme
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsIgic.PlaceOfSupplyScheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound_goods": .inboundGoods
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inboundGoods: "inbound_goods"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsIgic {
    public enum PlaceOfSupplyScheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inboundGoods
        case standard
        case other(String)
    }
}
