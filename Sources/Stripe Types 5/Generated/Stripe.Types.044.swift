public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundDestinationDetails: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var affirm: JSON?
        public var afterpayClearpay: Stripe.RefundDestinationDetailsAfterpayClearpay?
        public var alipay: JSON?
        public var alma: JSON?
        public var amazonPay: JSON?
        public var auBankTransfer: JSON?
        public var bizum: Stripe.RefundDestinationDetailsBizum?
        public var blik: Stripe.RefundDestinationDetailsBlik?
        public var brBankTransfer: Stripe.RefundDestinationDetailsBrBankTransfer?
        public var card: Stripe.RefundDestinationDetailsCard?
        public var cashapp: JSON?
        public var crypto: Stripe.RefundDestinationDetailsCrypto?
        public var customerCashBalance: JSON?
        public var eps: JSON?
        public var euBankTransfer: Stripe.RefundDestinationDetailsEuBankTransfer?
        public var gbBankTransfer: Stripe.RefundDestinationDetailsGbBankTransfer?
        public var giropay: JSON?
        public var grabpay: JSON?
        public var jpBankTransfer: Stripe.RefundDestinationDetailsJpBankTransfer?
        public var klarna: Stripe.RefundDestinationDetailsKlarna?
        public var mbWay: Stripe.RefundDestinationDetailsMbWay?
        public var multibanco: Stripe.RefundDestinationDetailsMultibanco?
        public var mxBankTransfer: Stripe.RefundDestinationDetailsMxBankTransfer?
        public var nzBankTransfer: JSON?
        public var p24: Stripe.RefundDestinationDetailsP24?
        public var paynow: JSON?
        public var paypal: Stripe.RefundDestinationDetailsPaypal?
        public var pix: JSON?
        public var revolut: JSON?
        public var scalapay: JSON?
        public var sofort: JSON?
        public var swish: Stripe.RefundDestinationDetailsSwish?
        public var thBankTransfer: Stripe.RefundDestinationDetailsThBankTransfer?
        public var twint: JSON?
        public var upi: Stripe.RefundDestinationDetailsUpi?
        public var usBankTransfer: Stripe.RefundDestinationDetailsUsBankTransfer?
        public var wechatPay: JSON?
        public var zip: JSON?

        @inline(never)
        public init(
            type: String,
            affirm: JSON? = nil,
            afterpayClearpay: Stripe.RefundDestinationDetailsAfterpayClearpay? = nil,
            alipay: JSON? = nil,
            alma: JSON? = nil,
            amazonPay: JSON? = nil,
            auBankTransfer: JSON? = nil,
            bizum: Stripe.RefundDestinationDetailsBizum? = nil,
            blik: Stripe.RefundDestinationDetailsBlik? = nil,
            brBankTransfer: Stripe.RefundDestinationDetailsBrBankTransfer? = nil,
            card: Stripe.RefundDestinationDetailsCard? = nil,
            cashapp: JSON? = nil,
            crypto: Stripe.RefundDestinationDetailsCrypto? = nil,
            customerCashBalance: JSON? = nil,
            eps: JSON? = nil,
            euBankTransfer: Stripe.RefundDestinationDetailsEuBankTransfer? = nil,
            gbBankTransfer: Stripe.RefundDestinationDetailsGbBankTransfer? = nil,
            giropay: JSON? = nil,
            grabpay: JSON? = nil,
            jpBankTransfer: Stripe.RefundDestinationDetailsJpBankTransfer? = nil,
            klarna: Stripe.RefundDestinationDetailsKlarna? = nil,
            mbWay: Stripe.RefundDestinationDetailsMbWay? = nil,
            multibanco: Stripe.RefundDestinationDetailsMultibanco? = nil,
            mxBankTransfer: Stripe.RefundDestinationDetailsMxBankTransfer? = nil,
            nzBankTransfer: JSON? = nil,
            p24: Stripe.RefundDestinationDetailsP24? = nil,
            paynow: JSON? = nil,
            paypal: Stripe.RefundDestinationDetailsPaypal? = nil,
            pix: JSON? = nil,
            revolut: JSON? = nil,
            scalapay: JSON? = nil,
            sofort: JSON? = nil,
            swish: Stripe.RefundDestinationDetailsSwish? = nil,
            thBankTransfer: Stripe.RefundDestinationDetailsThBankTransfer? = nil,
            twint: JSON? = nil,
            upi: Stripe.RefundDestinationDetailsUpi? = nil,
            usBankTransfer: Stripe.RefundDestinationDetailsUsBankTransfer? = nil,
            wechatPay: JSON? = nil,
            zip: JSON? = nil
        ) {
            self.type = type
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBankTransfer = auBankTransfer
            self.bizum = bizum
            self.blik = blik
            self.brBankTransfer = brBankTransfer
            self.card = card
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerCashBalance = customerCashBalance
            self.eps = eps
            self.euBankTransfer = euBankTransfer
            self.gbBankTransfer = gbBankTransfer
            self.giropay = giropay
            self.grabpay = grabpay
            self.jpBankTransfer = jpBankTransfer
            self.klarna = klarna
            self.mbWay = mbWay
            self.multibanco = multibanco
            self.mxBankTransfer = mxBankTransfer
            self.nzBankTransfer = nzBankTransfer
            self.p24 = p24
            self.paynow = paynow
            self.paypal = paypal
            self.pix = pix
            self.revolut = revolut
            self.scalapay = scalapay
            self.sofort = sofort
            self.swish = swish
            self.thBankTransfer = thBankTransfer
            self.twint = twint
            self.upi = upi
            self.usBankTransfer = usBankTransfer
            self.wechatPay = wechatPay
            self.zip = zip
        }
    }
}
