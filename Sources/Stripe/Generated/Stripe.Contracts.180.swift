public import Stripe_Calls_1
public import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path.Quote {
    public struct ComputedUpfrontLineItems: Sendable {
        package let contract: StripeContracts.API
        package let quote: String
    }
}

extension Stripe.Path.Quote {
    public var computedUpfrontLineItems: Stripe.Path.Quote.ComputedUpfrontLineItems { .init(contract: contract, quote: quote) }
}

extension Stripe.Path.Quote.ComputedUpfrontLineItems {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.Quotes.ComputedUpfrontLineItems.Reply.List {
        try await self.contract.quotes.computedUpfrontLineItems.list(
            quote: self.quote,
            StripeContracts6.Quotes.ComputedUpfrontLineItems.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
