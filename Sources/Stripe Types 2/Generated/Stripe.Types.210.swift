public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionWechatPayDisplayQrCode: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var hostedInstructionsUrl: String
        public var imageDataUrl: String
        public var imageUrlPng: String
        public var imageUrlSvg: String

        public init(data: String, hostedInstructionsUrl: String, imageDataUrl: String, imageUrlPng: String, imageUrlSvg: String) {
            self.data = data
            self.hostedInstructionsUrl = hostedInstructionsUrl
            self.imageDataUrl = imageDataUrl
            self.imageUrlPng = imageUrlPng
            self.imageUrlSvg = imageUrlSvg
        }
    }
}
