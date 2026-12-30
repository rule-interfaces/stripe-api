public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionPromptpayDisplayQrCode: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var hostedInstructionsUrl: String
        public var imageUrlPng: String
        public var imageUrlSvg: String

        public init(data: String, hostedInstructionsUrl: String, imageUrlPng: String, imageUrlSvg: String) {
            self.data = data
            self.hostedInstructionsUrl = hostedInstructionsUrl
            self.imageUrlPng = imageUrlPng
            self.imageUrlSvg = imageUrlSvg
        }
    }
}
