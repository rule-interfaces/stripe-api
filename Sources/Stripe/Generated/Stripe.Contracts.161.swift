public import Stripe_Calls_1
public import Stripe_Contracts_5
public import Stripe_Types

extension Stripe.Path.LinkedAccount {
    public struct Owners: Sendable {
        package let contract: StripeContracts.API
        package let account: String
    }
}

extension Stripe.Path.LinkedAccount {
    public var owners: Stripe.Path.LinkedAccount.Owners { .init(contract: contract, account: account) }
}

extension Stripe.Path.LinkedAccount.Owners {
    public func list(
        ownership: String,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.LinkedAccounts.Owners.Reply.List {
        try await self.contract.linkedAccounts.owners.list(
            account: self.account,
            StripeContracts5.LinkedAccounts.Owners.Request.ListQuery(ownership: ownership, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
