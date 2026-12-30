public import Coder
public import ISO_4217
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path {
    public struct Coupons: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var coupons: Stripe.Path.Coupons { .init(contract: contract) }
}

extension Stripe.Path.Coupons {
    public func list(
        created: StripeContracts3.Coupons.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Coupons.Reply.List {
        try await self.contract.coupons.list(StripeContracts3.Coupons.Request.ListQuery(created: created, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter))
    }

    public func create(
        amountOff: Int64? = nil,
        appliesTo: StripeContracts3.Coupons.Request.Create.AppliesTo? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        currencyOptions: [String: StripeContracts3.Coupons.Request.Create.CurrencyOptions]? = nil,
        duration: StripeContracts3.Coupons.Request.Create.Duration? = nil,
        durationInMonths: Int64? = nil,
        expand: [String]? = nil,
        id: String? = nil,
        maxRedemptions: Int64? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        name: String? = nil,
        percentOff: Double? = nil,
        redeemBy: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Coupon {
        try await self.contract.coupons.create(
            StripeContracts3.Coupons.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Coupons.Request.Create(
                amountOff: amountOff,
                appliesTo: appliesTo,
                currency: currency,
                currencyOptions: currencyOptions,
                duration: duration,
                durationInMonths: durationInMonths,
                expand: expand,
                id: id,
                maxRedemptions: maxRedemptions,
                metadata: metadata,
                name: name,
                percentOff: percentOff,
                redeemBy: redeemBy
            )
        )
    }
}
