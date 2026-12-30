public import Stripe_Calls_1
public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct PromotionCode: Sendable {
        package let contract: StripeContracts.API
        package let promotionCode: String
    }
}

extension Stripe.Path {
    public func promotionCode(_ promotionCode: String) -> Stripe.Path.PromotionCode { .init(contract: contract, promotionCode: promotionCode) }
}

extension Stripe.Path.PromotionCode {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.PromotionCode {
        try await self.contract.promotionCodes.get(promotionCode: self.promotionCode, StripeContracts6.PromotionCodes.Request.GetQuery(expand: expand))
    }

    public func update(
        active: Bool? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        restrictions: StripeContracts6.PromotionCodes.Request.Update.Restrictions? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.PromotionCode {
        try await self.contract.promotionCodes.update(
            promotionCode: self.promotionCode,
            StripeContracts6.PromotionCodes.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.PromotionCodes.Request.Update(active: active, expand: expand, metadata: metadata, restrictions: restrictions)
        )
    }
}
