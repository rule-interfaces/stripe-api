public import Stripe_Contracts_7
public import Stripe_Types

extension Stripe.Path.Subscriptions {
    public struct Search: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Subscriptions {
    public var search: Stripe.Path.Subscriptions.Search { .init(contract: contract) }
}

extension Stripe.Path.Subscriptions.Search {
    public func list(query: String, expand: [String]? = nil, limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts7.Subscriptions.Search.Reply.List {
        try await self.contract.subscriptions.search.list(StripeContracts7.Subscriptions.Search.Request.ListQuery(query: query, expand: expand, limit: limit, page: page))
    }
}
