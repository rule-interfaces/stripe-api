public import Stripe_Contracts_5
public import Stripe_Types

extension Stripe.Path {
    public struct LinkedAccounts: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var linkedAccounts: Stripe.Path.LinkedAccounts { .init(contract: contract) }
}

extension Stripe.Path.LinkedAccounts {
    public func list(
        accountHolder: StripeContracts5.LinkedAccounts.Request.ListQuery.AccountHolder? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        session: String? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.LinkedAccounts.Reply.List {
        try await self.contract.linkedAccounts.list(
            StripeContracts5.LinkedAccounts.Request.ListQuery(accountHolder: accountHolder, endingBefore: endingBefore, expand: expand, limit: limit, session: session, startingAfter: startingAfter)
        )
    }
}
