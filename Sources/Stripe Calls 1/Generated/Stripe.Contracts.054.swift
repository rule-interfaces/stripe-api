public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path {
    public struct CountrySpecs: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var countrySpecs: Stripe.Path.CountrySpecs { .init(contract: contract) }
}

extension Stripe.Path.CountrySpecs {
    public func list(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) async throws(Stripe.Failure) -> StripeContracts3.CountrySpecs.Reply.List {
        try await self.contract.countrySpecs.list(StripeContracts3.CountrySpecs.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter))
    }
}
