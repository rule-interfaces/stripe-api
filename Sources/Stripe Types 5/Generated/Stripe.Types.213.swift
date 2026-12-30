public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods.TypeValue
        public var standard: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultStandard?

        public init(standard: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultStandard? = nil) {
            self.standard = standard
            self.type = .standard
        }

        private init(type: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods.TypeValue, standard: Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultStandard?) {
            self.type = type
            self.standard = standard
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsDefaultInboundGoods {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case standard
    }
}
