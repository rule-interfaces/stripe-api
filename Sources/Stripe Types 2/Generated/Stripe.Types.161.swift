public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionAfterExpirationRecovery: Hashable, Sendable, JSON.Coded {
        public var allowPromotionCodes: Bool
        public var enabled: Bool
        public var expiresAt: Int64?
        public var url: String?

        public init(allowPromotionCodes: Bool, enabled: Bool, expiresAt: Int64? = nil, url: String? = nil) {
            self.allowPromotionCodes = allowPromotionCodes
            self.enabled = enabled
            self.expiresAt = expiresAt
            self.url = url
        }
    }
}
