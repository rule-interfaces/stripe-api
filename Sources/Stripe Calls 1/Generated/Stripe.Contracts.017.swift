public import Coder
public import ISO_4217
public import Stripe_Contracts_2
public import Stripe_Types

extension Stripe.Path.Balance {
    public struct History: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Balance {
    public var history: Stripe.Path.Balance.History { .init(contract: contract) }
}

extension Stripe.Path.Balance.History {
    public func list(
        created: StripeContracts2.Balance.History.Request.ListQuery.Created? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        payout: String? = nil,
        source: String? = nil,
        startingAfter: String? = nil,
        type: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.Balance.History.Reply.List {
        try await self.contract.balance.history.list(
            StripeContracts2.Balance.History.Request.ListQuery(
                created: created,
                currency: currency,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                payout: payout,
                source: source,
                startingAfter: startingAfter,
                type: type
            )
        )
    }
}
