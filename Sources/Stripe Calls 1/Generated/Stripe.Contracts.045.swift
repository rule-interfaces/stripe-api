public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.Checkout.Session {
    public struct LineItems: Sendable {
        package let contract: StripeContracts.API
        package let session: String
    }
}

extension Stripe.Path.Checkout.Session {
    public var lineItems: Stripe.Path.Checkout.Session.LineItems { .init(contract: contract, session: session) }
}

extension Stripe.Path.Checkout.Session.LineItems {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Checkout.Sessions.LineItems.Reply.List {
        try await self.contract.checkout.sessions.lineItems.list(
            session: self.session,
            StripeContracts3.Checkout.Sessions.LineItems.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
