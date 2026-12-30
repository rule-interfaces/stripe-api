public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.TestHelpers.Treasury {
    public struct InboundTransfer: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.TestHelpers.Treasury {
    public func inboundTransfer(_ id: String) -> Stripe.Path.TestHelpers.Treasury.InboundTransfer { .init(contract: contract, id: id) }
}

extension Stripe.Path.TestHelpers.Treasury.InboundTransfer {
    public func fail(
        expand: [String]? = nil,
        failureDetails: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail.FailureDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryInboundTransfer {
        try await self.contract.testHelpers.treasury.inboundTransfers.fail(
            id: self.id,
            StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.FailHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Fail(expand: expand, failureDetails: failureDetails)
        )
    }

    public func `return`(
        expand: [String]? = nil,
        failureDetails: StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return.FailureDetails? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryInboundTransfer {
        try await self.contract.testHelpers.treasury.inboundTransfers.`return`(
            id: self.id,
            StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.ReturnHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Return(expand: expand, failureDetails: failureDetails)
        )
    }

    public func succeed(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryInboundTransfer {
        try await self.contract.testHelpers.treasury.inboundTransfers.succeed(
            id: self.id,
            StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.SucceedHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Treasury.InboundTransfers.Request.Succeed(expand: expand)
        )
    }
}
