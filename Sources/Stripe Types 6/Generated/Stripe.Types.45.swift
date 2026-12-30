public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextAction: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var alipayHandleRedirect: Stripe.PaymentIntentNextActionAlipayHandleRedirect?
        public var blikAuthorize: JSON?
        public var boletoDisplayDetails: Stripe.PaymentIntentNextActionBoleto?
        public var cardAwaitNotification: Stripe.PaymentIntentNextActionCardAwaitNotification?
        public var cashappHandleRedirectOrDisplayQrCode: Stripe.PaymentIntentNextActionCashappHandleRedirectOrDisplayQrCode?
        public var displayBankTransferInstructions: Stripe.PaymentIntentNextActionDisplayBankTransferInstructions?
        public var klarnaDisplayQrCode: Stripe.PaymentIntentNextActionKlarnaDisplayQrCode?
        public var konbiniDisplayDetails: Stripe.PaymentIntentNextActionKonbini?
        public var multibancoDisplayDetails: Stripe.PaymentIntentNextActionDisplayMultibancoDetails?
        public var oxxoDisplayDetails: Stripe.PaymentIntentNextActionDisplayOxxoDetails?
        public var paynowDisplayQrCode: Stripe.PaymentIntentNextActionPaynowDisplayQrCode?
        public var pixDisplayQrCode: Stripe.PaymentIntentNextActionPixDisplayQrCode?
        public var promptpayDisplayQrCode: Stripe.PaymentIntentNextActionPromptpayDisplayQrCode?
        public var redirectToUrl: Stripe.PaymentIntentNextActionRedirectToUrl?
        public var swishHandleRedirectOrDisplayQrCode: Stripe.PaymentIntentNextActionSwishHandleRedirectOrDisplayQrCode?
        public var upiHandleRedirectOrDisplayQrCode: Stripe.PaymentIntentNextActionUpiHandleRedirectOrDisplayQrCode?
        public var useStripeSdk: JSON?
        public var verifyWithMicrodeposits: Stripe.PaymentIntentNextActionVerifyWithMicrodeposits?
        public var wechatPayDisplayQrCode: Stripe.PaymentIntentNextActionWechatPayDisplayQrCode?
        public var wechatPayRedirectToAndroidApp: Stripe.PaymentIntentNextActionWechatPayRedirectToAndroidApp?
        public var wechatPayRedirectToIosApp: Stripe.PaymentIntentNextActionWechatPayRedirectToIosApp?

        @inline(never)
        public init(
            type: String,
            alipayHandleRedirect: Stripe.PaymentIntentNextActionAlipayHandleRedirect? = nil,
            blikAuthorize: JSON? = nil,
            boletoDisplayDetails: Stripe.PaymentIntentNextActionBoleto? = nil,
            cardAwaitNotification: Stripe.PaymentIntentNextActionCardAwaitNotification? = nil,
            cashappHandleRedirectOrDisplayQrCode: Stripe.PaymentIntentNextActionCashappHandleRedirectOrDisplayQrCode? = nil,
            displayBankTransferInstructions: Stripe.PaymentIntentNextActionDisplayBankTransferInstructions? = nil,
            klarnaDisplayQrCode: Stripe.PaymentIntentNextActionKlarnaDisplayQrCode? = nil,
            konbiniDisplayDetails: Stripe.PaymentIntentNextActionKonbini? = nil,
            multibancoDisplayDetails: Stripe.PaymentIntentNextActionDisplayMultibancoDetails? = nil,
            oxxoDisplayDetails: Stripe.PaymentIntentNextActionDisplayOxxoDetails? = nil,
            paynowDisplayQrCode: Stripe.PaymentIntentNextActionPaynowDisplayQrCode? = nil,
            pixDisplayQrCode: Stripe.PaymentIntentNextActionPixDisplayQrCode? = nil,
            promptpayDisplayQrCode: Stripe.PaymentIntentNextActionPromptpayDisplayQrCode? = nil,
            redirectToUrl: Stripe.PaymentIntentNextActionRedirectToUrl? = nil,
            swishHandleRedirectOrDisplayQrCode: Stripe.PaymentIntentNextActionSwishHandleRedirectOrDisplayQrCode? = nil,
            upiHandleRedirectOrDisplayQrCode: Stripe.PaymentIntentNextActionUpiHandleRedirectOrDisplayQrCode? = nil,
            useStripeSdk: JSON? = nil,
            verifyWithMicrodeposits: Stripe.PaymentIntentNextActionVerifyWithMicrodeposits? = nil,
            wechatPayDisplayQrCode: Stripe.PaymentIntentNextActionWechatPayDisplayQrCode? = nil,
            wechatPayRedirectToAndroidApp: Stripe.PaymentIntentNextActionWechatPayRedirectToAndroidApp? = nil,
            wechatPayRedirectToIosApp: Stripe.PaymentIntentNextActionWechatPayRedirectToIosApp? = nil
        ) {
            self.type = type
            self.alipayHandleRedirect = alipayHandleRedirect
            self.blikAuthorize = blikAuthorize
            self.boletoDisplayDetails = boletoDisplayDetails
            self.cardAwaitNotification = cardAwaitNotification
            self.cashappHandleRedirectOrDisplayQrCode = cashappHandleRedirectOrDisplayQrCode
            self.displayBankTransferInstructions = displayBankTransferInstructions
            self.klarnaDisplayQrCode = klarnaDisplayQrCode
            self.konbiniDisplayDetails = konbiniDisplayDetails
            self.multibancoDisplayDetails = multibancoDisplayDetails
            self.oxxoDisplayDetails = oxxoDisplayDetails
            self.paynowDisplayQrCode = paynowDisplayQrCode
            self.pixDisplayQrCode = pixDisplayQrCode
            self.promptpayDisplayQrCode = promptpayDisplayQrCode
            self.redirectToUrl = redirectToUrl
            self.swishHandleRedirectOrDisplayQrCode = swishHandleRedirectOrDisplayQrCode
            self.upiHandleRedirectOrDisplayQrCode = upiHandleRedirectOrDisplayQrCode
            self.useStripeSdk = useStripeSdk
            self.verifyWithMicrodeposits = verifyWithMicrodeposits
            self.wechatPayDisplayQrCode = wechatPayDisplayQrCode
            self.wechatPayRedirectToAndroidApp = wechatPayRedirectToAndroidApp
            self.wechatPayRedirectToIosApp = wechatPayRedirectToIosApp
        }
    }
}
