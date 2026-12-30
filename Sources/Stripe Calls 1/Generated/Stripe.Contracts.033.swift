import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Billing {
    public struct FeedbackOption: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Billing {
    public func feedbackOption(_ id: String) -> Stripe.Path.Billing.FeedbackOption { .init(contract: contract, id: id) }
}

extension Stripe.Path.Billing.FeedbackOption {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.BillingFeedbackOption {
        try await self.contract.billing.feedbackOptions.get(id: self.id, StripeContracts2.Billing.FeedbackOptions.Request.GetQuery(expand: expand))
    }

    public func update(description: String? = nil, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.BillingFeedbackOption {
        try await self.contract.billing.feedbackOptions.update(
            id: self.id,
            StripeContracts2.Billing.FeedbackOptions.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.FeedbackOptions.Request.Update(description: description, expand: expand)
        )
    }

    public func deactivate(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.BillingFeedbackOption {
        try await self.contract.billing.feedbackOptions.deactivate(
            id: self.id,
            StripeContracts2.Billing.FeedbackOptions.Request.DeactivateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.FeedbackOptions.Request.Deactivate(expand: expand)
        )
    }
}
