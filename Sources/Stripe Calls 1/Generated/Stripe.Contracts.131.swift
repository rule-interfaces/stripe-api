public import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path.Prices {
    public struct Search: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Prices {
    public var search: Stripe.Path.Prices.Search { .init(contract: contract) }
}

extension Stripe.Path.Prices.Search {
    public func list(query: String, expand: [String]? = nil, limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts6.Prices.Search.Reply.List {
        try await self.contract.prices.search.list(StripeContracts6.Prices.Search.Request.ListQuery(query: query, expand: expand, limit: limit, page: page))
    }
}
