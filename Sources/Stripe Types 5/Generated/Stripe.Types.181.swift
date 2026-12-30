public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionSwishHandleRedirectOrDisplayQrCode: Hashable, Sendable, JSON.Coded {
        public var hostedInstructionsUrl: String
        public var qrCode: Stripe.PaymentIntentNextActionSwishQrCode

        public init(hostedInstructionsUrl: String, qrCode: Stripe.PaymentIntentNextActionSwishQrCode) {
            self.hostedInstructionsUrl = hostedInstructionsUrl
            self.qrCode = qrCode
        }
    }
}
