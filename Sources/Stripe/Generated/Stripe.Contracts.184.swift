public import Stripe_Calls_1
import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Review: Sendable {
        package let contract: StripeContracts.API
        package let review: String
    }
}

extension Stripe.Path {
    public func review(_ review: String) -> Stripe.Path.Review { .init(contract: contract, review: review) }
}

extension Stripe.Path.Review {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Review {
        try await self.contract.reviews.get(review: self.review, StripeContracts7.Reviews.Request.GetQuery(expand: expand))
    }

    public func approve(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Review {
        try await self.contract.reviews.approve(
            review: self.review,
            StripeContracts7.Reviews.Request.ApproveHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Reviews.Request.Approve(expand: expand)
        )
    }
}
