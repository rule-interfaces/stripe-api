public import Stripe_Calls_1
public import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path.Quote {
    public struct LineItems: Sendable {
        package let contract: StripeContracts.API
        package let quote: String
    }
}

extension Stripe.Path.Quote {
    public var lineItems: Stripe.Path.Quote.LineItems { .init(contract: contract, quote: quote) }
}

extension Stripe.Path.Quote.LineItems {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.Quotes.LineItems.Reply.List {
        try await self.contract.quotes.lineItems.list(
            quote: self.quote,
            StripeContracts6.Quotes.LineItems.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
