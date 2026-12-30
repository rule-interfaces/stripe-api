public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Billing {
    public struct FeedbackOptions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Billing {
    public var feedbackOptions: Stripe.Path.Billing.FeedbackOptions { .init(contract: contract) }
}

extension Stripe.Path.Billing.FeedbackOptions {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts2.Billing.FeedbackOptions.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.Billing.FeedbackOptions.Reply.List {
        try await self.contract.billing.feedbackOptions.list(
            StripeContracts2.Billing.FeedbackOptions.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter, status: status)
        )
    }

    public func create(description: String, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.BillingFeedbackOption {
        try await self.contract.billing.feedbackOptions.create(
            StripeContracts2.Billing.FeedbackOptions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.FeedbackOptions.Request.Create(description: description, expand: expand)
        )
    }
}
