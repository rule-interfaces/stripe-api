public import Stripe_Calls_1
public import Stripe_Contracts_6
public import Stripe_Types

extension Stripe.Path.PaymentLink {
    public struct LineItems: Sendable {
        package let contract: StripeContracts.API
        package let paymentLink: String
    }
}

extension Stripe.Path.PaymentLink {
    public var lineItems: Stripe.Path.PaymentLink.LineItems { .init(contract: contract, paymentLink: paymentLink) }
}

extension Stripe.Path.PaymentLink.LineItems {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.PaymentLinks.LineItems.Reply.List {
        try await self.contract.paymentLinks.lineItems.list(
            paymentLink: self.paymentLink,
            StripeContracts6.PaymentLinks.LineItems.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
