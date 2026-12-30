public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct Adjustment: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public func adjustment(_ id: String) -> Stripe.Path.V2.MoneyManagement.Adjustment { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.Adjustment {
    public func get() async throws(Stripe.Failure) -> Stripe.V2MoneyManagementAdjustment { try await self.contract.v2.moneyManagement.adjustments.get(id: self.id) }
}
