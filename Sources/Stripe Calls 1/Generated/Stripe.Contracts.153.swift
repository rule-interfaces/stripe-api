public import Stripe_Contracts_7
public import Stripe_Types

extension Stripe.Path {
    public struct Reviews: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var reviews: Stripe.Path.Reviews { .init(contract: contract) }
}

extension Stripe.Path.Reviews {
    public func list(
        created: StripeContracts7.Reviews.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts7.Reviews.Reply.List {
        try await self.contract.reviews.list(StripeContracts7.Reviews.Request.ListQuery(created: created, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter))
    }
}
