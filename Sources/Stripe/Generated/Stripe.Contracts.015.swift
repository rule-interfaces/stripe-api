public import Coder
public import ISO_4217
public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct InboundTransfers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Treasury {
    public var inboundTransfers: Stripe.Path.Treasury.InboundTransfers { .init(contract: contract) }
}

extension Stripe.Path.Treasury.InboundTransfers {
    public func list(
        financialAccount: String,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts9.Treasury.InboundTransfers.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Treasury.InboundTransfers.Reply.List {
        try await self.contract.treasury.inboundTransfers.list(
            StripeContracts9.Treasury.InboundTransfers.Request.ListQuery(
                financialAccount: financialAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                status: status
            )
        )
    }

    public func create(
        amount: Int64,
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        financialAccount: String,
        originPaymentMethod: String,
        description: String? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        statementDescriptor: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryInboundTransfer {
        try await self.contract.treasury.inboundTransfers.create(
            StripeContracts9.Treasury.InboundTransfers.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Treasury.InboundTransfers.Request.Create(
                amount: amount,
                currency: currency,
                financialAccount: financialAccount,
                originPaymentMethod: originPaymentMethod,
                description: description,
                expand: expand,
                metadata: metadata,
                statementDescriptor: statementDescriptor
            )
        )
    }
}
