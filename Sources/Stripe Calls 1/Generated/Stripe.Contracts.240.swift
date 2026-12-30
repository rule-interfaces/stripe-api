public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.TestHelpers.Treasury {
    public struct OutboundPayment: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.TestHelpers.Treasury {
    public func outboundPayment(_ id: String) -> Stripe.Path.TestHelpers.Treasury.OutboundPayment { .init(contract: contract, id: id) }
}

extension Stripe.Path.TestHelpers.Treasury.OutboundPayment {
    public func update(
        trackingDetails: StripeContracts9.TestHelpers.Treasury.OutboundPayments.Request.Update.TrackingDetails,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundPayment {
        try await self.contract.testHelpers.treasury.outboundPayments.update(
            id: self.id,
            StripeContracts9.TestHelpers.Treasury.OutboundPayments.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.OutboundPayments.Request.Update(trackingDetails: trackingDetails, expand: expand)
        )
    }

    public func fail(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundPayment {
        try await self.contract.testHelpers.treasury.outboundPayments.fail(
            id: self.id,
            StripeContracts9.TestHelpers.Treasury.OutboundPayments.Request.FailHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.OutboundPayments.Request.Fail(expand: expand)
        )
    }

    public func post(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundPayment {
        try await self.contract.testHelpers.treasury.outboundPayments.post(
            id: self.id,
            StripeContracts9.TestHelpers.Treasury.OutboundPayments.Request.PostHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.OutboundPayments.Request.Post(expand: expand)
        )
    }

    public func `return`(
        expand: [String]? = nil,
        returnedDetails: StripeContracts9.TestHelpers.Treasury.OutboundPayments.Request.Return.ReturnedDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundPayment {
        try await self.contract.testHelpers.treasury.outboundPayments.`return`(
            id: self.id,
            StripeContracts9.TestHelpers.Treasury.OutboundPayments.Request.ReturnHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.OutboundPayments.Request.Return(expand: expand, returnedDetails: returnedDetails)
        )
    }
}
