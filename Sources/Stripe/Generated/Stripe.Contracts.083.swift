public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct InboundTransfer: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public func inboundTransfer(_ id: String) -> Stripe.Path.V2.MoneyManagement.InboundTransfer { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.InboundTransfer {
    public func get() async throws(Stripe.Failure) -> Stripe.V2MoneyManagementInboundTransfer { try await self.contract.v2.moneyManagement.inboundTransfers.get(id: self.id) }
}
