public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path.FinancialConnections.Account {
    public struct Owners: Sendable {
        package let contract: StripeContracts.API
        package let account: String
    }
}

extension Stripe.Path.FinancialConnections.Account {
    public var owners: Stripe.Path.FinancialConnections.Account.Owners { .init(contract: contract, account: account) }
}

extension Stripe.Path.FinancialConnections.Account.Owners {
    public func list(
        ownership: String,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.FinancialConnections.Accounts.Owners.Reply.List {
        try await self.contract.financialConnections.accounts.owners.list(
            account: self.account,
            StripeContracts4.FinancialConnections.Accounts.Owners.Request.ListQuery(ownership: ownership, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
