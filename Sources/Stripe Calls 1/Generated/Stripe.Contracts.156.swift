public import Coder
public import ISO_4217
public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path {
    public struct ShippingRates: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var shippingRates: Stripe.Path.ShippingRates { .init(contract: contract) }
}

extension Stripe.Path.ShippingRates {
    public func list(
        active: Bool? = nil,
        created: StripeContracts7.ShippingRates.Request.ListQuery.Created? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts7.ShippingRates.Reply.List {
        try await self.contract.shippingRates.list(
            StripeContracts7.ShippingRates.Request.ListQuery(
                active: active,
                created: created,
                currency: currency,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        displayName: String,
        deliveryEstimate: StripeContracts7.ShippingRates.Request.Create.DeliveryEstimate? = nil,
        expand: [String]? = nil,
        fixedAmount: StripeContracts7.ShippingRates.Request.Create.FixedAmount? = nil,
        metadata: [String: String]? = nil,
        taxBehavior: StripeContracts7.ShippingRates.Request.Create.TaxBehavior? = nil,
        taxCode: String? = nil,
        type: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ShippingRate {
        try await self.contract.shippingRates.create(
            StripeContracts7.ShippingRates.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.ShippingRates.Request.Create(
                displayName: displayName,
                deliveryEstimate: deliveryEstimate,
                expand: expand,
                fixedAmount: fixedAmount,
                metadata: metadata,
                taxBehavior: taxBehavior,
                taxCode: taxCode,
                type: type
            )
        )
    }
}
