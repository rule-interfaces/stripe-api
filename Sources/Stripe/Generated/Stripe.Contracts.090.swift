public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct TransactionEntry: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public func transactionEntry(_ id: String) -> Stripe.Path.V2.MoneyManagement.TransactionEntry { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.TransactionEntry {
    public func get() async throws(Stripe.Failure) -> Stripe.V2MoneyManagementTransactionEntry { try await self.contract.v2.moneyManagement.transactionEntries.get(id: self.id) }
}
