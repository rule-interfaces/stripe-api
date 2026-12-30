public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionSwishQrCode: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var imageUrlPng: String
        public var imageUrlSvg: String
        public var expiresAt: Int64?

        public init(data: String, imageUrlPng: String, imageUrlSvg: String, expiresAt: Int64? = nil) {
            self.data = data
            self.imageUrlPng = imageUrlPng
            self.imageUrlSvg = imageUrlSvg
            self.expiresAt = expiresAt
        }
    }
}
