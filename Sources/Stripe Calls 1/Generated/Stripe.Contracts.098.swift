public import Stripe_Contracts_5
public import Stripe_Types

extension Stripe.Path.Issuing {
    public struct Authorizations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Issuing {
    public var authorizations: Stripe.Path.Issuing.Authorizations { .init(contract: contract) }
}

extension Stripe.Path.Issuing.Authorizations {
    public func list(
        card: String? = nil,
        cardholder: String? = nil,
        created: StripeContracts5.Issuing.Authorizations.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts5.Issuing.Authorizations.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.Issuing.Authorizations.Reply.List {
        try await self.contract.issuing.authorizations.list(
            StripeContracts5.Issuing.Authorizations.Request.ListQuery(
                card: card,
                cardholder: cardholder,
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                status: status
            )
        )
    }
}
