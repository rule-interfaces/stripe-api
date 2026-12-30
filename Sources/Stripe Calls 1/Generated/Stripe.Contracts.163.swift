public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct SubscriptionItems: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var subscriptionItems: Stripe.Path.SubscriptionItems { .init(contract: contract) }
}

extension Stripe.Path.SubscriptionItems {
    public func list(
        subscription: String,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts7.SubscriptionItems.Reply.List {
        try await self.contract.subscriptionItems.list(
            StripeContracts7.SubscriptionItems.Request.ListQuery(subscription: subscription, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        subscription: String,
        billingThresholds: Stripe.Change<StripeContracts7.SubscriptionItems.Request.Create.BillingThresholds>? = nil,
        currentTrial: StripeContracts7.SubscriptionItems.Request.Create.CurrentTrial? = nil,
        discounts: Stripe.Change<[StripeContracts7.SubscriptionItems.Request.Create.Discounts]>? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        paymentBehavior: StripeContracts7.SubscriptionItems.Request.Create.PaymentBehavior? = nil,
        price: String? = nil,
        priceData: StripeContracts7.SubscriptionItems.Request.Create.PriceData? = nil,
        prorationBehavior: StripeContracts7.SubscriptionItems.Request.Create.ProrationBehavior? = nil,
        prorationDate: Int64? = nil,
        quantity: Int64? = nil,
        taxRates: Stripe.Change<[String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.SubscriptionItem {
        try await self.contract.subscriptionItems.create(
            StripeContracts7.SubscriptionItems.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.SubscriptionItems.Request.Create(
                subscription: subscription,
                billingThresholds: billingThresholds,
                currentTrial: currentTrial,
                discounts: discounts,
                expand: expand,
                metadata: metadata,
                paymentBehavior: paymentBehavior,
                price: price,
                priceData: priceData,
                prorationBehavior: prorationBehavior,
                prorationDate: prorationDate,
                quantity: quantity,
                taxRates: taxRates
            )
        )
    }
}
