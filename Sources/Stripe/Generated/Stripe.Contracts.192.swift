public import Stripe_Calls_1
public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_7

extension Stripe.Path {
    public struct Item: Sendable {
        package let contract: StripeContracts.API
        package let item: String
    }
}

extension Stripe.Path {
    public func item(_ item: String) -> Stripe.Path.Item { .init(contract: contract, item: item) }
}

extension Stripe.Path.Item {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.SubscriptionItem {
        try await self.contract.subscriptionItems.get(item: self.item, StripeContracts7.SubscriptionItems.Request.GetQuery(expand: expand))
    }

    public func update(
        billingThresholds: Stripe.Change<StripeContracts7.SubscriptionItems.Request.Update.BillingThresholds>? = nil,
        currentTrial: StripeContracts7.SubscriptionItems.Request.Update.CurrentTrial? = nil,
        discounts: Stripe.Change<[StripeContracts7.SubscriptionItems.Request.Update.Discounts]>? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        offSession: Bool? = nil,
        paymentBehavior: StripeContracts7.SubscriptionItems.Request.Update.PaymentBehavior? = nil,
        price: String? = nil,
        priceData: StripeContracts7.SubscriptionItems.Request.Update.PriceData? = nil,
        prorationBehavior: StripeContracts7.SubscriptionItems.Request.Update.ProrationBehavior? = nil,
        prorationDate: Int64? = nil,
        quantity: Int64? = nil,
        taxRates: Stripe.Change<[String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.SubscriptionItem {
        try await self.contract.subscriptionItems.update(
            item: self.item,
            StripeContracts7.SubscriptionItems.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.SubscriptionItems.Request.Update(
                billingThresholds: billingThresholds,
                currentTrial: currentTrial,
                discounts: discounts,
                expand: expand,
                metadata: metadata,
                offSession: offSession,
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

    public func delete(
        clearUsage: Bool? = nil,
        paymentBehavior: StripeContracts7.SubscriptionItems.Request.Delete.PaymentBehavior? = nil,
        prorationBehavior: StripeContracts7.SubscriptionItems.Request.Delete.ProrationBehavior? = nil,
        prorationDate: Int64? = nil
    ) async throws(Stripe.Failure) -> Stripe.DeletedSubscriptionItem {
        try await self.contract.subscriptionItems.delete(
            item: self.item,
            StripeContracts7.SubscriptionItems.Request.Delete(clearUsage: clearUsage, paymentBehavior: paymentBehavior, prorationBehavior: prorationBehavior, prorationDate: prorationDate)
        )
    }
}
