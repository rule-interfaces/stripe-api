public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.Customers {
    public struct Search: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Customers {
    public var search: Stripe.Path.Customers.Search { .init(contract: contract) }
}

extension Stripe.Path.Customers.Search {
    public func list(query: String, expand: [String]? = nil, limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts3.Customers.Search.Reply.List {
        try await self.contract.customers.search.list(StripeContracts3.Customers.Search.Request.ListQuery(query: query, expand: expand, limit: limit, page: page))
    }
}
