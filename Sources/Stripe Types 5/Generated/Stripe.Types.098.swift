public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentNextAction: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var blikAuthorize: JSON?
        public var cashappHandleRedirectOrDisplayQrCode: Stripe.PaymentIntentNextActionCashappHandleRedirectOrDisplayQrCode?
        public var pixDisplayQrCode: Stripe.SetupIntentNextActionPixDisplayQrCode?
        public var redirectToUrl: Stripe.SetupIntentNextActionRedirectToUrl?
        public var upiHandleRedirectOrDisplayQrCode: Stripe.PaymentIntentNextActionUpiHandleRedirectOrDisplayQrCode?
        public var useStripeSdk: JSON?
        public var verifyWithMicrodeposits: Stripe.SetupIntentNextActionVerifyWithMicrodeposits?

        public init(
            type: String,
            blikAuthorize: JSON? = nil,
            cashappHandleRedirectOrDisplayQrCode: Stripe.PaymentIntentNextActionCashappHandleRedirectOrDisplayQrCode? = nil,
            pixDisplayQrCode: Stripe.SetupIntentNextActionPixDisplayQrCode? = nil,
            redirectToUrl: Stripe.SetupIntentNextActionRedirectToUrl? = nil,
            upiHandleRedirectOrDisplayQrCode: Stripe.PaymentIntentNextActionUpiHandleRedirectOrDisplayQrCode? = nil,
            useStripeSdk: JSON? = nil,
            verifyWithMicrodeposits: Stripe.SetupIntentNextActionVerifyWithMicrodeposits? = nil
        ) {
            self.type = type
            self.blikAuthorize = blikAuthorize
            self.cashappHandleRedirectOrDisplayQrCode = cashappHandleRedirectOrDisplayQrCode
            self.pixDisplayQrCode = pixDisplayQrCode
            self.redirectToUrl = redirectToUrl
            self.upiHandleRedirectOrDisplayQrCode = upiHandleRedirectOrDisplayQrCode
            self.useStripeSdk = useStripeSdk
            self.verifyWithMicrodeposits = verifyWithMicrodeposits
        }
    }
}
