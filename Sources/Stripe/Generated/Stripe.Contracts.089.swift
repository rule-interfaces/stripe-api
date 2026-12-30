public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct RecipientVerification: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public func recipientVerification(_ id: String) -> Stripe.Path.V2.MoneyManagement.RecipientVerification { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.RecipientVerification {
    public func get() async throws(Stripe.Failure) -> Stripe.V2MoneyManagementRecipientVerification { try await self.contract.v2.moneyManagement.recipientVerifications.get(id: self.id) }

    public func acknowledge(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementRecipientVerification {
        try await self.contract.v2.moneyManagement.recipientVerifications.acknowledge(
            id: self.id,
            StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.AcknowledgeHeaders(idempotencyKey: idempotencyKey)
        )
    }
}
