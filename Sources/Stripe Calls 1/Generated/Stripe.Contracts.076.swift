public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path.FinancialConnections {
    public struct Accounts: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.FinancialConnections {
    public var accounts: Stripe.Path.FinancialConnections.Accounts { .init(contract: contract) }
}

extension Stripe.Path.FinancialConnections.Accounts {
    public func list(
        accountHolder: StripeContracts4.FinancialConnections.Accounts.Request.ListQuery.AccountHolder? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        session: String? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.FinancialConnections.Accounts.Reply.List {
        try await self.contract.financialConnections.accounts.list(
            StripeContracts4.FinancialConnections.Accounts.Request.ListQuery(
                accountHolder: accountHolder,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                session: session,
                startingAfter: startingAfter
            )
        )
    }
}
