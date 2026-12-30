public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionCashappQrCode: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Int64
        public var imageUrlPng: String
        public var imageUrlSvg: String

        public init(expiresAt: Int64, imageUrlPng: String, imageUrlSvg: String) {
            self.expiresAt = expiresAt
            self.imageUrlPng = imageUrlPng
            self.imageUrlSvg = imageUrlSvg
        }
    }
}
