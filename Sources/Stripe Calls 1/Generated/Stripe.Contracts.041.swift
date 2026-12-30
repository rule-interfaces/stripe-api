public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.Charges {
    public struct Search: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Charges {
    public var search: Stripe.Path.Charges.Search { .init(contract: contract) }
}

extension Stripe.Path.Charges.Search {
    public func list(query: String, expand: [String]? = nil, limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts3.Charges.Search.Reply.List {
        try await self.contract.charges.search.list(StripeContracts3.Charges.Search.Request.ListQuery(query: query, expand: expand, limit: limit, page: page))
    }
}
