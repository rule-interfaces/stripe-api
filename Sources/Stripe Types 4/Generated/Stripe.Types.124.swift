public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationFleetReportedBreakdown: Hashable, Sendable, JSON.Coded {
        public var fuel: Stripe.IssuingAuthorizationFleetFuelPriceData?
        public var nonFuel: Stripe.IssuingAuthorizationFleetNonFuelPriceData?
        public var tax: Stripe.IssuingAuthorizationFleetTaxData?

        public init(fuel: Stripe.IssuingAuthorizationFleetFuelPriceData? = nil, nonFuel: Stripe.IssuingAuthorizationFleetNonFuelPriceData? = nil, tax: Stripe.IssuingAuthorizationFleetTaxData? = nil) {
            self.fuel = fuel
            self.nonFuel = nonFuel
            self.tax = tax
        }
    }
}
