public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path.Invoices {
    public struct Search: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Invoices {
    public var search: Stripe.Path.Invoices.Search { .init(contract: contract) }
}

extension Stripe.Path.Invoices.Search {
    public func list(query: String, expand: [String]? = nil, limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts4.Invoices.Search.Reply.List {
        try await self.contract.invoices.search.list(StripeContracts4.Invoices.Search.Request.ListQuery(query: query, expand: expand, limit: limit, page: page))
    }
}
