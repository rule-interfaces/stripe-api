public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionPaynowDisplayQrCode: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var imageUrlPng: String
        public var imageUrlSvg: String
        public var hostedInstructionsUrl: String?

        public init(data: String, imageUrlPng: String, imageUrlSvg: String, hostedInstructionsUrl: String? = nil) {
            self.data = data
            self.imageUrlPng = imageUrlPng
            self.imageUrlSvg = imageUrlSvg
            self.hostedInstructionsUrl = hostedInstructionsUrl
        }
    }
}
