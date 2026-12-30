public import Coder
public import Decimal
public import ISO_4217
public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path {
    public struct Plans: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var plans: Stripe.Path.Plans { .init(contract: contract) }
}

extension Stripe.Path.Plans {
    public func list(
        active: Bool? = nil,
        created: StripeContracts6.Plans.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        product: String? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.Plans.Reply.List {
        try await self.contract.plans.list(
            StripeContracts6.Plans.Request.ListQuery(active: active, created: created, endingBefore: endingBefore, expand: expand, limit: limit, product: product, startingAfter: startingAfter)
        )
    }

    public func create(
        currency: Coder::Coder.Text<ISO.`4217`.Code>,
        interval: StripeContracts6.Plans.Request.Create.Interval,
        active: Bool? = nil,
        amount: Int64? = nil,
        amountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
        billingScheme: StripeContracts6.Plans.Request.Create.BillingScheme? = nil,
        expand: [String]? = nil,
        id: String? = nil,
        intervalCount: Int64? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        meter: String? = nil,
        nickname: String? = nil,
        product: StripeContracts6.Plans.Request.Create.Product? = nil,
        tiers: [StripeContracts6.Plans.Request.Create.Tiers]? = nil,
        tiersMode: StripeContracts6.Plans.Request.Create.TiersMode? = nil,
        transformUsage: StripeContracts6.Plans.Request.Create.TransformUsage? = nil,
        trialPeriodDays: Int64? = nil,
        usageType: StripeContracts6.Plans.Request.Create.UsageType? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Plan {
        try await self.contract.plans.create(
            StripeContracts6.Plans.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Plans.Request.Create(
                currency: currency,
                interval: interval,
                active: active,
                amount: amount,
                amountDecimal: amountDecimal,
                billingScheme: billingScheme,
                expand: expand,
                id: id,
                intervalCount: intervalCount,
                metadata: metadata,
                meter: meter,
                nickname: nickname,
                product: product,
                tiers: tiers,
                tiersMode: tiersMode,
                transformUsage: transformUsage,
                trialPeriodDays: trialPeriodDays,
                usageType: usageType
            )
        )
    }
}
