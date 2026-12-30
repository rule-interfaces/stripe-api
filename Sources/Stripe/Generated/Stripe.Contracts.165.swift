public import Stripe_Calls_1
public import Stripe_Contracts_5
public import Stripe_Types

extension Stripe.Path.PaymentIntent {
    public struct AmountDetailsLineItems: Sendable {
        package let contract: StripeContracts.API
        package let intent: String
    }
}

extension Stripe.Path.PaymentIntent {
    public var amountDetailsLineItems: Stripe.Path.PaymentIntent.AmountDetailsLineItems { .init(contract: contract, intent: intent) }
}

extension Stripe.Path.PaymentIntent.AmountDetailsLineItems {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.PaymentIntents.AmountDetailsLineItems.Reply.List {
        try await self.contract.paymentIntents.amountDetailsLineItems.list(
            intent: self.intent,
            StripeContracts5.PaymentIntents.AmountDetailsLineItems.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
