public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductRegistrationsResourceCountryOptionsThailand: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.TaxProductRegistrationsResourceCountryOptionsThailand.TypeValue

        public init() {
            self.type = .simplified
        }

        private init(type: Stripe.TaxProductRegistrationsResourceCountryOptionsThailand.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsThailand.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.TaxProductRegistrationsResourceCountryOptionsThailand {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case simplified
    }
}
