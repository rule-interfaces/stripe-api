public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionFleetReportedBreakdown: Hashable, Sendable, JSON.Coded {
        public var fuel: Stripe.IssuingTransactionFleetFuelPriceData?
        public var nonFuel: Stripe.IssuingTransactionFleetNonFuelPriceData?
        public var tax: Stripe.IssuingTransactionFleetTaxData?

        public init(fuel: Stripe.IssuingTransactionFleetFuelPriceData? = nil, nonFuel: Stripe.IssuingTransactionFleetNonFuelPriceData? = nil, tax: Stripe.IssuingTransactionFleetTaxData? = nil) {
            self.fuel = fuel
            self.nonFuel = nonFuel
            self.tax = tax
        }
    }
}
