public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct RecipientVerifications: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var recipientVerifications: Stripe.Path.V2.MoneyManagement.RecipientVerifications { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.RecipientVerifications {
    public func create(payoutMethod: String, recipient: String? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementRecipientVerification {
        try await self.contract.v2.moneyManagement.recipientVerifications.create(
            StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.MoneyManagement.RecipientVerifications.Request.Create(payoutMethod: payoutMethod, recipient: recipient)
        )
    }
}
