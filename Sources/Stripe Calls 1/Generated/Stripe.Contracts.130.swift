public import Coder
public import Decimal
public import ISO_4217
public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path {
    public struct Prices: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var prices: Stripe.Path.Prices { .init(contract: contract) }
}

extension Stripe.Path.Prices {
    public func list(
        active: Bool? = nil,
        created: StripeContracts6.Prices.Request.ListQuery.Created? = nil,
        currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        lookupKeys: [String]? = nil,
        product: String? = nil,
        recurring: StripeContracts6.Prices.Request.ListQuery.Recurring? = nil,
        startingAfter: String? = nil,
        type: StripeContracts6.Prices.Request.ListQuery.TypeValue? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.Prices.Reply.List {
        try await self.contract.prices.list(
            StripeContracts6.Prices.Request.ListQuery(
                active: active,
                created: created,
                currency: currency,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                lookupKeys: lookupKeys,
                product: product,
                recurring: recurring,
                startingAfter: startingAfter,
                type: type
            )
        )
    }

    public func create(
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        active: Bool? = nil,
        billingScheme: StripeContracts6.Prices.Request.Create.BillingScheme? = nil,
        currencyOptions: [String: StripeContracts6.Prices.Request.Create.CurrencyOptions]? = nil,
        customUnitAmount: StripeContracts6.Prices.Request.Create.CustomUnitAmount? = nil,
        expand: [String]? = nil,
        lookupKey: String? = nil,
        metadata: [String: String]? = nil,
        nickname: String? = nil,
        product: String? = nil,
        productData: StripeContracts6.Prices.Request.Create.ProductData? = nil,
        recurring: StripeContracts6.Prices.Request.Create.Recurring? = nil,
        taxBehavior: StripeContracts6.Prices.Request.Create.TaxBehavior? = nil,
        tiers: [StripeContracts6.Prices.Request.Create.Tiers]? = nil,
        tiersMode: StripeContracts6.Prices.Request.Create.TiersMode? = nil,
        transferLookupKey: Bool? = nil,
        transformQuantity: StripeContracts6.Prices.Request.Create.TransformQuantity? = nil,
        unitAmount: Int64? = nil,
        unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Price {
        try await self.contract.prices.create(
            StripeContracts6.Prices.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Prices.Request.Create(
                currency: currency,
                active: active,
                billingScheme: billingScheme,
                currencyOptions: currencyOptions,
                customUnitAmount: customUnitAmount,
                expand: expand,
                lookupKey: lookupKey,
                metadata: metadata,
                nickname: nickname,
                product: product,
                productData: productData,
                recurring: recurring,
                taxBehavior: taxBehavior,
                tiers: tiers,
                tiersMode: tiersMode,
                transferLookupKey: transferLookupKey,
                transformQuantity: transformQuantity,
                unitAmount: unitAmount,
                unitAmountDecimal: unitAmountDecimal
            )
        )
    }
}
