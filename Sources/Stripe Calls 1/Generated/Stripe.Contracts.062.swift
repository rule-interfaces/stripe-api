public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path {
    public struct Disputes: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var disputes: Stripe.Path.Disputes { .init(contract: contract) }
}

extension Stripe.Path.Disputes {
    public func list(
        charge: String? = nil,
        created: StripeContracts4.Disputes.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        paymentIntent: String? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.Disputes.Reply.List {
        try await self.contract.disputes.list(
            StripeContracts4.Disputes.Request.ListQuery(
                charge: charge,
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                paymentIntent: paymentIntent,
                startingAfter: startingAfter
            )
        )
    }
}
