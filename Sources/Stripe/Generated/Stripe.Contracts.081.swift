public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct FinancialAccount: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public func financialAccount(_ id: String) -> Stripe.Path.V2.MoneyManagement.FinancialAccount { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.FinancialAccount {
    public func get(include: [String]? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementFinancialAccount {
        try await self.contract.v2.moneyManagement.financialAccounts.get(id: self.id, StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.GetQuery(include: include))
    }

    public func update(displayName: String? = nil, metadata: [String: String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementFinancialAccount {
        try await self.contract.v2.moneyManagement.financialAccounts.update(
            id: self.id,
            StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.Update(displayName: displayName, metadata: metadata)
        )
    }
}
