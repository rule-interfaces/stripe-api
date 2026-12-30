public import Coder
public import ISO_4217
public import Stripe_Contracts_2
public import Stripe_Types

extension Stripe.Path {
    public struct BalanceTransactions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var balanceTransactions: Stripe.Path.BalanceTransactions { .init(contract: contract) }
}

extension Stripe.Path.BalanceTransactions {
    public func list(
        created: StripeContracts2.BalanceTransactions.Request.ListQuery.Created? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        payout: String? = nil,
        source: String? = nil,
        startingAfter: String? = nil,
        type: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.BalanceTransactions.Reply.List {
        try await self.contract.balanceTransactions.list(
            StripeContracts2.BalanceTransactions.Request.ListQuery(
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
