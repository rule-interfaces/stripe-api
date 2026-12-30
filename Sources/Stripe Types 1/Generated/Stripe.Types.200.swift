public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionPixDisplayQrCode: Hashable, Sendable, JSON.Coded {
        public var data: String?
        public var expiresAt: Int64?
        public var hostedInstructionsUrl: String?
        public var imageUrlPng: String?
        public var imageUrlSvg: String?

        public init(data: String? = nil, expiresAt: Int64? = nil, hostedInstructionsUrl: String? = nil, imageUrlPng: String? = nil, imageUrlSvg: String? = nil) {
            self.data = data
            self.expiresAt = expiresAt
            self.hostedInstructionsUrl = hostedInstructionsUrl
            self.imageUrlPng = imageUrlPng
            self.imageUrlSvg = imageUrlSvg
        }
    }
}
