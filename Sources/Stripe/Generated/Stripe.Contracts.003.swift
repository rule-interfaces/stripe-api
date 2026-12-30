public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.TestHelpers {
    public struct Refund: Sendable {
        package let contract: StripeContracts.API
        package let refund: String
    }
}

extension Stripe.Path.TestHelpers {
    public func refund(_ refund: String) -> Stripe.Path.TestHelpers.Refund { .init(contract: contract, refund: refund) }
}

extension Stripe.Path.TestHelpers.Refund {
    public func expire(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Refund {
        try await self.contract.testHelpers.refunds.expire(
            refund: self.refund,
            StripeContracts9.TestHelpers.Refunds.Request.ExpireHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Refunds.Request.Expire(expand: expand)
        )
    }
}
