public import Stripe_Calls_1
import Stripe_Contracts_11
public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.TestHelpers.MoneyManagement {
    public struct RecipientVerifications: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.TestHelpers.MoneyManagement {
    public var recipientVerifications: Stripe.Path.V2.TestHelpers.MoneyManagement.RecipientVerifications { .init(contract: contract) }
}

extension Stripe.Path.V2.TestHelpers.MoneyManagement.RecipientVerifications {
    public func create(
        matchResult: StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.Create.MatchResult,
        payoutMethod: String,
        recipient: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementRecipientVerification {
        try await self.contract.v2.testHelpers.moneyManagement.recipientVerifications.create(
            StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.V2.TestHelpers.MoneyManagement.RecipientVerifications.Request.Create(matchResult: matchResult, payoutMethod: payoutMethod, recipient: recipient)
        )
    }
}
