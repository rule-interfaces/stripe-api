public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct FinancialAddress: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public func financialAddress(_ id: String) -> Stripe.Path.V2.MoneyManagement.FinancialAddress { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.FinancialAddress {
    public func get() async throws(Stripe.Failure) -> Stripe.V2MoneyManagementFinancialAddress { try await self.contract.v2.moneyManagement.financialAddresses.get(id: self.id) }
}
