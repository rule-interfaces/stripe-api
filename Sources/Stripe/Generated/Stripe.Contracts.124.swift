public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe.Path {
    public struct Coupon: Sendable {
        package let contract: StripeContracts.API
        package let coupon: String
    }
}

extension Stripe.Path {
    public func coupon(_ coupon: String) -> Stripe.Path.Coupon { .init(contract: contract, coupon: coupon) }
}

extension Stripe.Path.Coupon {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Coupon {
        try await self.contract.coupons.get(coupon: self.coupon, StripeContracts3.Coupons.Request.GetQuery(expand: expand))
    }

    public func update(
        currencyOptions: [String: StripeContracts3.Coupons.Request.Update.CurrencyOptions]? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        name: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Coupon {
        try await self.contract.coupons.update(
            coupon: self.coupon,
            StripeContracts3.Coupons.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Coupons.Request.Update(currencyOptions: currencyOptions, expand: expand, metadata: metadata, name: name)
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedCoupon { try await self.contract.coupons.delete(coupon: self.coupon) }
}
