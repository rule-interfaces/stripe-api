public import Stripe_Contracts_2
public import Stripe_Types

extension Stripe.Path {
    public struct ApplicationFees: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var applicationFees: Stripe.Path.ApplicationFees { .init(contract: contract) }
}

extension Stripe.Path.ApplicationFees {
    public func list(
        charge: String? = nil,
        created: StripeContracts2.ApplicationFees.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.ApplicationFees.Reply.List {
        try await self.contract.applicationFees.list(
            StripeContracts2.ApplicationFees.Request.ListQuery(charge: charge, created: created, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
