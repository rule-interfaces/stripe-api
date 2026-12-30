public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct ReceivedCredit: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public func receivedCredit(_ id: String) -> Stripe.Path.V2.MoneyManagement.ReceivedCredit { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.ReceivedCredit {
    public func get() async throws(Stripe.Failure) -> Stripe.V2MoneyManagementReceivedCredit { try await self.contract.v2.moneyManagement.receivedCredits.get(id: self.id) }
}
