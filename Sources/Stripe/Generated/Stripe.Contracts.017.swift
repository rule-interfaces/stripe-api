public import Coder
public import ISO_4217
public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct OutboundTransfers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Treasury {
    public var outboundTransfers: Stripe.Path.Treasury.OutboundTransfers { .init(contract: contract) }
}

extension Stripe.Path.Treasury.OutboundTransfers {
    public func list(
        financialAccount: String,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts9.Treasury.OutboundTransfers.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Treasury.OutboundTransfers.Reply.List {
        try await self.contract.treasury.outboundTransfers.list(
            StripeContracts9.Treasury.OutboundTransfers.Request.ListQuery(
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
        description: String? = nil,
        destinationPaymentMethod: String? = nil,
        destinationPaymentMethodData: StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodData? = nil,
        destinationPaymentMethodOptions: StripeContracts9.Treasury.OutboundTransfers.Request.Create.DestinationPaymentMethodOptions? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        statementDescriptor: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer {
        try await self.contract.treasury.outboundTransfers.create(
            StripeContracts9.Treasury.OutboundTransfers.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Treasury.OutboundTransfers.Request.Create(
                amount: amount,
                currency: currency,
                financialAccount: financialAccount,
                description: description,
                destinationPaymentMethod: destinationPaymentMethod,
                destinationPaymentMethodData: destinationPaymentMethodData,
                destinationPaymentMethodOptions: destinationPaymentMethodOptions,
                expand: expand,
                metadata: metadata,
                statementDescriptor: statementDescriptor
            )
        )
    }
}
