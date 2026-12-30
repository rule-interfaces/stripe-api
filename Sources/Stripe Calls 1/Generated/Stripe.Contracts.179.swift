import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Tax {
    public struct Location: Sendable {
        package let contract: StripeContracts.API
        package let location: String
    }
}

extension Stripe.Path.Tax {
    public func location(_ location: String) -> Stripe.Path.Tax.Location { .init(contract: contract, location: location) }
}

extension Stripe.Path.Tax.Location {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TaxLocation {
        try await self.contract.tax.locations.get(location: self.location, StripeContracts8.Tax.Locations.Request.GetQuery(expand: expand))
    }
}
