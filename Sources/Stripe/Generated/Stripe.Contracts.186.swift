public import Stripe_Calls_1
public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path {
    public struct ShippingRateToken: Sendable {
        package let contract: StripeContracts.API
        package let shippingRateToken: String
    }
}

extension Stripe.Path {
    public func shippingRateToken(_ shippingRateToken: String) -> Stripe.Path.ShippingRateToken { .init(contract: contract, shippingRateToken: shippingRateToken) }
}

extension Stripe.Path.ShippingRateToken {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ShippingRate {
        try await self.contract.shippingRates.get(shippingRateToken: self.shippingRateToken, StripeContracts7.ShippingRates.Request.GetQuery(expand: expand))
    }

    public func update(
        active: Bool? = nil,
        expand: [String]? = nil,
        fixedAmount: StripeContracts7.ShippingRates.Request.Update.FixedAmount? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        taxBehavior: StripeContracts7.ShippingRates.Request.Update.TaxBehavior? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ShippingRate {
        try await self.contract.shippingRates.update(
            shippingRateToken: self.shippingRateToken,
            StripeContracts7.ShippingRates.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.ShippingRates.Request.Update(active: active, expand: expand, fixedAmount: fixedAmount, metadata: metadata, taxBehavior: taxBehavior)
        )
    }
}
