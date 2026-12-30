public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionCashappHandleRedirectOrDisplayQrCode: Hashable, Sendable, JSON.Coded {
        public var hostedInstructionsUrl: String
        public var mobileAuthUrl: String
        public var qrCode: Stripe.PaymentIntentNextActionCashappQrCode

        public init(hostedInstructionsUrl: String, mobileAuthUrl: String, qrCode: Stripe.PaymentIntentNextActionCashappQrCode) {
            self.hostedInstructionsUrl = hostedInstructionsUrl
            self.mobileAuthUrl = mobileAuthUrl
            self.qrCode = qrCode
        }
    }
}
