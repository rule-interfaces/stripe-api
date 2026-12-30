public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct OutboundPayments: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var outboundPayments: Stripe.Path.V2.MoneyManagement.OutboundPayments { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.OutboundPayments {
    public func list(
        created: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.ListQuery.Created? = nil,
        limit: Int64? = nil,
        page: String? = nil,
        recipient: String? = nil,
        status: [StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.ListQuery.Status]? = nil
    ) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.OutboundPayments.Reply.List {
        try await self.contract.v2.moneyManagement.outboundPayments.list(
            StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.ListQuery(created: created, limit: limit, page: page, recipient: recipient, status: status)
        )
    }

    public func create(
        amount: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.Amount,
        from: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.From,
        to: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To,
        description: String? = nil,
        metadata: [String: String]? = nil,
        recipientNotification: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.RecipientNotification? = nil,
        recipientVerification: String? = nil,
        statementDescriptor: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundPayment {
        try await self.contract.v2.moneyManagement.outboundPayments.create(
            StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create(
                amount: amount,
                from: from,
                to: to,
                description: description,
                metadata: metadata,
                recipientNotification: recipientNotification,
                recipientVerification: recipientVerification,
                statementDescriptor: statementDescriptor
            )
        )
    }
}
