public import Stripe_Calls_1
import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path {
    public struct Country: Sendable {
        package let contract: StripeContracts.API
        package let country: String
    }
}

extension Stripe.Path {
    public func country(_ country: String) -> Stripe.Path.Country { .init(contract: contract, country: country) }
}

extension Stripe.Path.Country {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.CountrySpec {
        try await self.contract.countrySpecs.get(country: self.country, StripeContracts3.CountrySpecs.Request.GetQuery(expand: expand))
    }
}
