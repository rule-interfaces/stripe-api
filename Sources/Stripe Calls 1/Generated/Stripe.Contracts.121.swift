public import Stripe_Contracts_5
public import Stripe_Types

extension Stripe.Path.PaymentIntents {
    public struct Search: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.PaymentIntents {
    public var search: Stripe.Path.PaymentIntents.Search { .init(contract: contract) }
}

extension Stripe.Path.PaymentIntents.Search {
    public func list(query: String, expand: [String]? = nil, limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts5.PaymentIntents.Search.Reply.List {
        try await self.contract.paymentIntents.search.list(StripeContracts5.PaymentIntents.Search.Request.ListQuery(query: query, expand: expand, limit: limit, page: page))
    }
}
