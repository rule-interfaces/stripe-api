public import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path.Products {
    public struct Search: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Products {
    public var search: Stripe.Path.Products.Search { .init(contract: contract) }
}

extension Stripe.Path.Products.Search {
    public func list(query: String, expand: [String]? = nil, limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts6.Products.Search.Reply.List {
        try await self.contract.products.search.list(StripeContracts6.Products.Search.Request.ListQuery(query: query, expand: expand, limit: limit, page: page))
    }
}
