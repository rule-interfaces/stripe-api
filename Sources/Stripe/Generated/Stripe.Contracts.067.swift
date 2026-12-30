public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.MoneyManagement {
    public struct InboundTransfers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.MoneyManagement {
    public var inboundTransfers: Stripe.Path.V2.MoneyManagement.InboundTransfers { .init(contract: contract) }
}

extension Stripe.Path.V2.MoneyManagement.InboundTransfers {
    public func list(
        created: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.ListQuery.Created? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.InboundTransfers.Reply.List {
        try await self.contract.v2.moneyManagement.inboundTransfers.list(StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.ListQuery(created: created, limit: limit, page: page))
    }

    public func create(
        amount: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create.Amount,
        from: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create.From,
        to: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create.To,
        description: String? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementInboundTransfer {
        try await self.contract.v2.moneyManagement.inboundTransfers.create(
            StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create(amount: amount, from: from, to: to, description: description, metadata: metadata)
        )
    }
}
