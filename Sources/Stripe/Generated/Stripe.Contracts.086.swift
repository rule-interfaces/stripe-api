public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct PayoutIntent: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public func payoutIntent(_ id: String) -> Stripe.Path.V2.MoneyManagement.PayoutIntent { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.MoneyManagement.PayoutIntent {
    public func get() async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent { try await self.contract.v2.moneyManagement.payoutIntents.get(id: self.id) }

    public func update(
        description: String? = nil,
        metadata: [String: String]? = nil,
        recipientNotification: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.RecipientNotification? = nil,
        scheduleOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.ScheduleOptions? = nil,
        statementDescriptor: String? = nil,
        to: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent {
        try await self.contract.v2.moneyManagement.payoutIntents.update(
            id: self.id,
            StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update(
                description: description,
                metadata: metadata,
                recipientNotification: recipientNotification,
                scheduleOptions: scheduleOptions,
                statementDescriptor: statementDescriptor,
                to: to
            )
        )
    }

    public func cancel(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent {
        try await self.contract.v2.moneyManagement.payoutIntents.cancel(id: self.id, StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.CancelHeaders(idempotencyKey: idempotencyKey))
    }

    public func confirm(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent {
        try await self.contract.v2.moneyManagement.payoutIntents.confirm(id: self.id, StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.ConfirmHeaders(idempotencyKey: idempotencyKey))
    }

    public func refreshFxQuote(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent {
        try await self.contract.v2.moneyManagement.payoutIntents.refreshFxQuote(
            id: self.id,
            StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.RefreshFxQuoteHeaders(idempotencyKey: idempotencyKey)
        )
    }

    public func refreshRecipientVerification(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent {
        try await self.contract.v2.moneyManagement.payoutIntents.refreshRecipientVerification(
            id: self.id,
            StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.RefreshRecipientVerificationHeaders(idempotencyKey: idempotencyKey)
        )
    }
}
