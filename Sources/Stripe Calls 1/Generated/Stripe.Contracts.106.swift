public import Stripe_Contracts_5
public import Stripe_Types

extension Stripe.Path.Issuing {
    public struct Transactions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Issuing {
    public var transactions: Stripe.Path.Issuing.Transactions { .init(contract: contract) }
}

extension Stripe.Path.Issuing.Transactions {
    public func list(
        card: String? = nil,
        cardholder: String? = nil,
        created: StripeContracts5.Issuing.Transactions.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        type: StripeContracts5.Issuing.Transactions.Request.ListQuery.TypeValue? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.Issuing.Transactions.Reply.List {
        try await self.contract.issuing.transactions.list(
            StripeContracts5.Issuing.Transactions.Request.ListQuery(
                card: card,
                cardholder: cardholder,
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                type: type
            )
        )
    }
}
