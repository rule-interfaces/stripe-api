public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types

extension Stripe.Path.V2.MoneyManagement {
    public struct TransactionEntries: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var transactionEntries: Stripe.Path.V2.MoneyManagement.TransactionEntries { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.TransactionEntries {
    public func list(
        created: StripeContracts1.V2.MoneyManagement.TransactionEntries.Request.ListQuery.Created? = nil,
        limit: Int64? = nil,
        page: String? = nil,
        transaction: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.TransactionEntries.Reply.List {
        try await self.contract.v2.moneyManagement.transactionEntries.list(
            StripeContracts1.V2.MoneyManagement.TransactionEntries.Request.ListQuery(created: created, limit: limit, page: page, transaction: transaction)
        )
    }
}
