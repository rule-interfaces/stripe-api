public import JSON
import Stripe_Contracts_8
public import Stripe_Types

extension Stripe.Path.Terminal {
    public struct Refunds: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Terminal {
    public var refunds: Stripe.Path.Terminal.Refunds { .init(contract: contract) }
}

extension Stripe.Path.Terminal.Refunds {
    public func create(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> JSON {
        try await self.contract.terminal.refunds.create(
            StripeContracts8.Terminal.Refunds.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.Refunds.Request.Create(expand: expand)
        )
    }
}
