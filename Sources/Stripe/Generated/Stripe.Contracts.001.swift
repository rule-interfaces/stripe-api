public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.TestHelpers.Treasury {
    public struct OutboundTransfer: Sendable {
        package let contract: StripeContracts.API
        package let outboundTransfer: String
    }
}

extension Stripe.Path.TestHelpers.Treasury {
    public func outboundTransfer(_ outboundTransfer: String) -> Stripe.Path.TestHelpers.Treasury.OutboundTransfer { .init(contract: contract, outboundTransfer: outboundTransfer) }
}

extension Stripe.Path.TestHelpers.Treasury.OutboundTransfer {
    public func update(
        trackingDetails: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update.TrackingDetails,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer {
        try await self.contract.testHelpers.treasury.outboundTransfers.update(
            outboundTransfer: self.outboundTransfer,
            StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Update(trackingDetails: trackingDetails, expand: expand)
        )
    }

    public func fail(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer {
        try await self.contract.testHelpers.treasury.outboundTransfers.fail(
            outboundTransfer: self.outboundTransfer,
            StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.FailHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Fail(expand: expand)
        )
    }

    public func post(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer {
        try await self.contract.testHelpers.treasury.outboundTransfers.post(
            outboundTransfer: self.outboundTransfer,
            StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.PostHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Post(expand: expand)
        )
    }

    public func `return`(
        expand: [String]? = nil,
        returnedDetails: StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Return.ReturnedDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer {
        try await self.contract.testHelpers.treasury.outboundTransfers.`return`(
            outboundTransfer: self.outboundTransfer,
            StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.ReturnHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.OutboundTransfers.Request.Return(expand: expand, returnedDetails: returnedDetails)
        )
    }
}
