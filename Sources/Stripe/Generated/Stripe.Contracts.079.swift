public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types

extension Stripe.Path.V2.MoneyManagement {
    public struct Transactions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var transactions: Stripe.Path.V2.MoneyManagement.Transactions { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.Transactions {
    public func list(
        created: StripeContracts1.V2.MoneyManagement.Transactions.Request.ListQuery.Created? = nil,
        financialAccount: String? = nil,
        flow: String? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.Transactions.Reply.List {
        try await self.contract.v2.moneyManagement.transactions.list(
            StripeContracts1.V2.MoneyManagement.Transactions.Request.ListQuery(created: created, financialAccount: financialAccount, flow: flow, limit: limit, page: page)
        )
    }
}
