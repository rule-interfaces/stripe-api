public import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path.Radar {
    public struct EarlyFraudWarnings: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Radar {
    public var earlyFraudWarnings: Stripe.Path.Radar.EarlyFraudWarnings { .init(contract: contract) }
}

extension Stripe.Path.Radar.EarlyFraudWarnings {
    public func list(
        charge: String? = nil,
        created: StripeContracts6.Radar.EarlyFraudWarnings.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        paymentIntent: String? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.Radar.EarlyFraudWarnings.Reply.List {
        try await self.contract.radar.earlyFraudWarnings.list(
            StripeContracts6.Radar.EarlyFraudWarnings.Request.ListQuery(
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
