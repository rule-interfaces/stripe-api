public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentNextActionPixDisplayQrCode: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var expiresAt: Int64
        public var hostedInstructionsUrl: String
        public var imageUrlPng: String
        public var imageUrlSvg: String

        public init(data: String, expiresAt: Int64, hostedInstructionsUrl: String, imageUrlPng: String, imageUrlSvg: String) {
            self.data = data
            self.expiresAt = expiresAt
            self.hostedInstructionsUrl = hostedInstructionsUrl
            self.imageUrlPng = imageUrlPng
            self.imageUrlSvg = imageUrlSvg
        }
    }
}
