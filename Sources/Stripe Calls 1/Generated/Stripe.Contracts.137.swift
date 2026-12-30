public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct PromotionCodes: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var promotionCodes: Stripe.Path.PromotionCodes { .init(contract: contract) }
}

extension Stripe.Path.PromotionCodes {
    public func list(
        active: Bool? = nil,
        code: String? = nil,
        coupon: String? = nil,
        created: StripeContracts6.PromotionCodes.Request.ListQuery.Created? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.PromotionCodes.Reply.List {
        try await self.contract.promotionCodes.list(
            StripeContracts6.PromotionCodes.Request.ListQuery(
                active: active,
                code: code,
                coupon: coupon,
                created: created,
                customer: customer,
                customerAccount: customerAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        promotion: StripeContracts6.PromotionCodes.Request.Create.Promotion,
        active: Bool? = nil,
        code: String? = nil,
        customer: String? = nil,
        customerAccount: String? = nil,
        expand: [String]? = nil,
        expiresAt: Int64? = nil,
        maxRedemptions: Int64? = nil,
        metadata: [String: String]? = nil,
        restrictions: StripeContracts6.PromotionCodes.Request.Create.Restrictions? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PromotionCode {
        try await self.contract.promotionCodes.create(
            StripeContracts6.PromotionCodes.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PromotionCodes.Request.Create(
                promotion: promotion,
                active: active,
                code: code,
                customer: customer,
                customerAccount: customerAccount,
                expand: expand,
                expiresAt: expiresAt,
                maxRedemptions: maxRedemptions,
                metadata: metadata,
                restrictions: restrictions
            )
        )
    }
}
