public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct Transaction: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public func transaction(_ id: String) -> Stripe.Path.V2.MoneyManagement.Transaction { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.Transaction {
    public func get() async throws(Stripe.Failure) -> Stripe.V2MoneyManagementTransaction { try await self.contract.v2.moneyManagement.transactions.get(id: self.id) }

    public func update(description: String? = nil, metadata: [String: String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementTransaction {
        try await self.contract.v2.moneyManagement.transactions.update(
            id: self.id,
            StripeContracts1.V2.MoneyManagement.Transactions.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.MoneyManagement.Transactions.Request.Update(description: description, metadata: metadata)
        )
    }

    public func refreshRegulatoryReceipt(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementTransaction {
        try await self.contract.v2.moneyManagement.transactions.refreshRegulatoryReceipt(
            id: self.id,
            StripeContracts1.V2.MoneyManagement.Transactions.Request.RefreshRegulatoryReceiptHeaders(idempotencyKey: idempotencyKey)
        )
    }
}
