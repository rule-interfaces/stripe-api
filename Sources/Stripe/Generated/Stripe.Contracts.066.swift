public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct FinancialAddresses: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var financialAddresses: Stripe.Path.V2.MoneyManagement.FinancialAddresses { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.FinancialAddresses {
    public func list(financialAccount: String? = nil, limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.FinancialAddresses.Reply.List {
        try await self.contract.v2.moneyManagement.financialAddresses.list(
            StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.ListQuery(financialAccount: financialAccount, limit: limit, page: page)
        )
    }

    public func create(
        financialAccount: String,
        bankAccount: StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create.BankAccount? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementFinancialAddress {
        try await self.contract.v2.moneyManagement.financialAddresses.create(
            StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create(financialAccount: financialAccount, bankAccount: bankAccount)
        )
    }
}
