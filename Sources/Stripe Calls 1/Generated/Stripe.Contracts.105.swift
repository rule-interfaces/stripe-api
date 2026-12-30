public import Stripe_Contracts_5
public import Stripe_Types

extension Stripe.Path.Issuing {
    public struct Tokens: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Issuing {
    public var tokens: Stripe.Path.Issuing.Tokens { .init(contract: contract) }
}

extension Stripe.Path.Issuing.Tokens {
    public func list(
        card: String,
        created: StripeContracts5.Issuing.Tokens.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts5.Issuing.Tokens.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.Issuing.Tokens.Reply.List {
        try await self.contract.issuing.tokens.list(
            StripeContracts5.Issuing.Tokens.Request.ListQuery(card: card, created: created, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter, status: status)
        )
    }
}
