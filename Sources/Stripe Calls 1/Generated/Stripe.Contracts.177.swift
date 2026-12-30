import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Tax {
    public struct Calculation: Sendable {
        package let contract: StripeContracts.API
        package let calculation: String
    }
}

extension Stripe.Path.Tax {
    public func calculation(_ calculation: String) -> Stripe.Path.Tax.Calculation { .init(contract: contract, calculation: calculation) }
}

extension Stripe.Path.Tax.Calculation {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TaxCalculation {
        try await self.contract.tax.calculations.get(calculation: self.calculation, StripeContracts8.Tax.Calculations.Request.GetQuery(expand: expand))
    }
}
