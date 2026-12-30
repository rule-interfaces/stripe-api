public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductRegistrationsResourceCountryOptionsUsMassTransitParkingTax: Hashable, Sendable, JSON.Coded {
        public var jurisdiction: String

        public init(jurisdiction: String) {
            self.jurisdiction = jurisdiction
        }
    }
}
