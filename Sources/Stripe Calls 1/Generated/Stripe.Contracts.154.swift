public import Stripe_Contracts_7
public import Stripe_Types

extension Stripe.Path {
    public struct SetupAttempts: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var setupAttempts: Stripe.Path.SetupAttempts { .init(contract: contract) }
}

extension Stripe.Path.SetupAttempts {
    public func list(
        setupIntent: String,
        created: StripeContracts7.SetupAttempts.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts7.SetupAttempts.Reply.List {
        try await self.contract.setupAttempts.list(
            StripeContracts7.SetupAttempts.Request.ListQuery(setupIntent: setupIntent, created: created, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
