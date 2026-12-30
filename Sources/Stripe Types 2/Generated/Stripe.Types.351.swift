public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductRegistrationsResourceCountryOptionsCaProvinceStandard: Hashable, Sendable, JSON.Coded {
        public var province: String

        public init(province: String) {
            self.province = province
        }
    }
}
