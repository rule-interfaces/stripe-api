public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct PayoutIntents: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var payoutIntents: Stripe.Path.V2.MoneyManagement.PayoutIntents { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.PayoutIntents {
    public func list(limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.PayoutIntents.Reply.List {
        try await self.contract.v2.moneyManagement.payoutIntents.list(StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.ListQuery(limit: limit, page: page))
    }

    public func create(
        amount: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.Amount,
        from: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.From,
        to: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To,
        confirmationMethod: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.ConfirmationMethod? = nil,
        description: String? = nil,
        metadata: [String: String]? = nil,
        recipientNotification: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.RecipientNotification? = nil,
        scheduleOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.ScheduleOptions? = nil,
        statementDescriptor: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent {
        try await self.contract.v2.moneyManagement.payoutIntents.create(
            StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create(
                amount: amount,
                from: from,
                to: to,
                confirmationMethod: confirmationMethod,
                description: description,
                metadata: metadata,
                recipientNotification: recipientNotification,
                scheduleOptions: scheduleOptions,
                statementDescriptor: statementDescriptor
            )
        )
    }
}
