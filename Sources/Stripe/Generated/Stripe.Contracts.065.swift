public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types

extension Stripe.Path.V2.MoneyManagement {
    public struct FinancialAccounts: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var financialAccounts: Stripe.Path.V2.MoneyManagement.FinancialAccounts { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.FinancialAccounts {
    public func list(
        include: [String]? = nil,
        limit: Int64? = nil,
        page: String? = nil,
        statuses: [StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.ListQuery.Statuses]? = nil
    ) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.FinancialAccounts.Reply.List {
        try await self.contract.v2.moneyManagement.financialAccounts.list(
            StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.ListQuery(include: include, limit: limit, page: page, statuses: statuses)
        )
    }
}
