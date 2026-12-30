public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var achCreditTransfer: Stripe.PaymentMethodDetailsAchCreditTransfer?
        public var achDebit: Stripe.PaymentMethodDetailsAchDebit?
        public var acssDebit: Stripe.PaymentMethodDetailsPaymentRecordAcssDebit?
        public var affirm: Stripe.PaymentMethodDetailsPaymentRecordAffirm?
        public var afterpayClearpay: Stripe.PaymentMethodDetailsPaymentRecordAfterpayClearpay?
        public var alipay: Stripe.PaymentMethodDetailsPaymentRecordAlipay?
        public var alma: Stripe.PaymentMethodDetailsPaymentRecordAlma?
        public var amazonPay: Stripe.PaymentMethodDetailsPaymentRecordAmazonPay?
        public var auBecsDebit: Stripe.PaymentMethodDetailsPaymentRecordAuBecsDebit?
        public var bacsDebit: Stripe.PaymentMethodDetailsPaymentRecordBacsDebit?
        public var bancontact: Stripe.PaymentMethodDetailsPaymentRecordBancontact?
        public var billie: Stripe.PaymentMethodDetailsPaymentRecordBillie?
        public var billingDetails: Stripe.PaymentsPrimitivesPaymentRecordsResourceBillingDetails?
        public var bizum: Stripe.PaymentMethodDetailsPaymentRecordBizum?
        public var blik: Stripe.PaymentMethodDetailsPaymentRecordBlik?
        public var boleto: Stripe.PaymentMethodDetailsPaymentRecordBoleto?
        public var card: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails?
        public var cardPresent: Stripe.PaymentMethodDetailsCardPresent?
        public var cashapp: Stripe.PaymentMethodDetailsPaymentRecordCashapp?
        public var crypto: Stripe.PaymentMethodDetailsCrypto?
        public var custom: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCustomDetails?
        public var customerBalance: JSON?
        public var eps: Stripe.PaymentMethodDetailsPaymentRecordEps?
        public var fpx: Stripe.PaymentMethodDetailsFpx?
        public var giropay: Stripe.PaymentMethodDetailsPaymentRecordGiropay?
        public var grabpay: Stripe.PaymentMethodDetailsGrabpay?
        public var ideal: Stripe.PaymentMethodDetailsPaymentRecordIdeal?
        public var interacPresent: Stripe.PaymentMethodDetailsInteracPresent?
        public var kakaoPay: Stripe.PaymentMethodDetailsPaymentRecordKakaoPay?
        public var klarna: Stripe.PaymentMethodDetailsPaymentRecordKlarna?
        public var konbini: Stripe.PaymentMethodDetailsPaymentRecordKonbini?
        public var krCard: Stripe.PaymentMethodDetailsKrCard?
        public var link: Stripe.PaymentMethodDetailsPaymentRecordLink?
        public var mbWay: JSON?
        public var mobilepay: Stripe.PaymentMethodDetailsPaymentRecordMobilepay?
        public var momo: Stripe.PaymentMethodDetailsPaymentRecordMomo?
        public var multibanco: Stripe.PaymentMethodDetailsPaymentRecordMultibanco?
        public var naverPay: Stripe.PaymentMethodDetailsPaymentRecordNaverPay?
        public var nzBankAccount: Stripe.PaymentMethodDetailsPaymentRecordNzBankAccount?
        public var oxxo: Stripe.PaymentMethodDetailsPaymentRecordOxxo?
        public var p24: Stripe.PaymentMethodDetailsPaymentRecordP24?
        public var payByBank: JSON?
        public var payco: Stripe.PaymentMethodDetailsPaymentRecordPayco?
        public var paymentMethod: String?
        public var paynow: Stripe.PaymentMethodDetailsPaymentRecordPaynow?
        public var paypal: Stripe.PaymentMethodDetailsPaypal?
        public var paypay: Stripe.PaymentMethodDetailsPaymentRecordPaypay?
        public var payto: Stripe.PaymentMethodDetailsPaymentRecordPayto?
        public var pix: Stripe.PaymentMethodDetailsPaymentRecordPix?
        public var promptpay: Stripe.PaymentMethodDetailsPaymentRecordPromptpay?
        public var revolutPay: Stripe.PaymentMethodDetailsPaymentRecordRevolutPay?
        public var samsungPay: Stripe.PaymentMethodDetailsPaymentRecordSamsungPay?
        public var satispay: Stripe.PaymentMethodDetailsPaymentRecordSatispay?
        public var scalapay: Stripe.PaymentMethodDetailsPaymentRecordScalapay?
        public var sepaDebit: Stripe.PaymentMethodDetailsPaymentRecordSepaDebit?
        public var sequra: Stripe.PaymentMethodDetailsPaymentRecordSequra?
        public var sofort: Stripe.PaymentMethodDetailsPaymentRecordSofort?
        public var stripeAccount: JSON?
        public var sunbit: Stripe.PaymentMethodDetailsPaymentRecordSunbit?
        public var swish: Stripe.PaymentMethodDetailsPaymentRecordSwish?
        public var twint: Stripe.PaymentMethodDetailsPaymentRecordTwint?
        public var upi: Stripe.PaymentMethodDetailsPaymentRecordUpi?
        public var usBankAccount: Stripe.PaymentMethodDetailsPaymentRecordUsBankAccount?
        public var wechat: JSON?
        public var wechatPay: Stripe.PaymentMethodDetailsPaymentRecordWechatPay?
        public var wero: JSON?
        public var zip: JSON?

        @inline(never)
        public init(
            type: String,
            achCreditTransfer: Stripe.PaymentMethodDetailsAchCreditTransfer? = nil,
            achDebit: Stripe.PaymentMethodDetailsAchDebit? = nil,
            acssDebit: Stripe.PaymentMethodDetailsPaymentRecordAcssDebit? = nil,
            affirm: Stripe.PaymentMethodDetailsPaymentRecordAffirm? = nil,
            afterpayClearpay: Stripe.PaymentMethodDetailsPaymentRecordAfterpayClearpay? = nil,
            alipay: Stripe.PaymentMethodDetailsPaymentRecordAlipay? = nil,
            alma: Stripe.PaymentMethodDetailsPaymentRecordAlma? = nil,
            amazonPay: Stripe.PaymentMethodDetailsPaymentRecordAmazonPay? = nil,
            auBecsDebit: Stripe.PaymentMethodDetailsPaymentRecordAuBecsDebit? = nil,
            bacsDebit: Stripe.PaymentMethodDetailsPaymentRecordBacsDebit? = nil,
            bancontact: Stripe.PaymentMethodDetailsPaymentRecordBancontact? = nil,
            billie: Stripe.PaymentMethodDetailsPaymentRecordBillie? = nil,
            billingDetails: Stripe.PaymentsPrimitivesPaymentRecordsResourceBillingDetails? = nil,
            bizum: Stripe.PaymentMethodDetailsPaymentRecordBizum? = nil,
            blik: Stripe.PaymentMethodDetailsPaymentRecordBlik? = nil,
            boleto: Stripe.PaymentMethodDetailsPaymentRecordBoleto? = nil,
            card: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetails? = nil,
            cardPresent: Stripe.PaymentMethodDetailsCardPresent? = nil,
            cashapp: Stripe.PaymentMethodDetailsPaymentRecordCashapp? = nil,
            crypto: Stripe.PaymentMethodDetailsCrypto? = nil,
            custom: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCustomDetails? = nil,
            customerBalance: JSON? = nil,
            eps: Stripe.PaymentMethodDetailsPaymentRecordEps? = nil,
            fpx: Stripe.PaymentMethodDetailsFpx? = nil,
            giropay: Stripe.PaymentMethodDetailsPaymentRecordGiropay? = nil,
            grabpay: Stripe.PaymentMethodDetailsGrabpay? = nil,
            ideal: Stripe.PaymentMethodDetailsPaymentRecordIdeal? = nil,
            interacPresent: Stripe.PaymentMethodDetailsInteracPresent? = nil,
            kakaoPay: Stripe.PaymentMethodDetailsPaymentRecordKakaoPay? = nil,
            klarna: Stripe.PaymentMethodDetailsPaymentRecordKlarna? = nil,
            konbini: Stripe.PaymentMethodDetailsPaymentRecordKonbini? = nil,
            krCard: Stripe.PaymentMethodDetailsKrCard? = nil,
            link: Stripe.PaymentMethodDetailsPaymentRecordLink? = nil,
            mbWay: JSON? = nil,
            mobilepay: Stripe.PaymentMethodDetailsPaymentRecordMobilepay? = nil,
            momo: Stripe.PaymentMethodDetailsPaymentRecordMomo? = nil,
            multibanco: Stripe.PaymentMethodDetailsPaymentRecordMultibanco? = nil,
            naverPay: Stripe.PaymentMethodDetailsPaymentRecordNaverPay? = nil,
            nzBankAccount: Stripe.PaymentMethodDetailsPaymentRecordNzBankAccount? = nil,
            oxxo: Stripe.PaymentMethodDetailsPaymentRecordOxxo? = nil,
            p24: Stripe.PaymentMethodDetailsPaymentRecordP24? = nil,
            payByBank: JSON? = nil,
            payco: Stripe.PaymentMethodDetailsPaymentRecordPayco? = nil,
            paymentMethod: String? = nil,
            paynow: Stripe.PaymentMethodDetailsPaymentRecordPaynow? = nil,
            paypal: Stripe.PaymentMethodDetailsPaypal? = nil,
            paypay: Stripe.PaymentMethodDetailsPaymentRecordPaypay? = nil,
            payto: Stripe.PaymentMethodDetailsPaymentRecordPayto? = nil,
            pix: Stripe.PaymentMethodDetailsPaymentRecordPix? = nil,
            promptpay: Stripe.PaymentMethodDetailsPaymentRecordPromptpay? = nil,
            revolutPay: Stripe.PaymentMethodDetailsPaymentRecordRevolutPay? = nil,
            samsungPay: Stripe.PaymentMethodDetailsPaymentRecordSamsungPay? = nil,
            satispay: Stripe.PaymentMethodDetailsPaymentRecordSatispay? = nil,
            scalapay: Stripe.PaymentMethodDetailsPaymentRecordScalapay? = nil,
            sepaDebit: Stripe.PaymentMethodDetailsPaymentRecordSepaDebit? = nil,
            sequra: Stripe.PaymentMethodDetailsPaymentRecordSequra? = nil,
            sofort: Stripe.PaymentMethodDetailsPaymentRecordSofort? = nil,
            stripeAccount: JSON? = nil,
            sunbit: Stripe.PaymentMethodDetailsPaymentRecordSunbit? = nil,
            swish: Stripe.PaymentMethodDetailsPaymentRecordSwish? = nil,
            twint: Stripe.PaymentMethodDetailsPaymentRecordTwint? = nil,
            upi: Stripe.PaymentMethodDetailsPaymentRecordUpi? = nil,
            usBankAccount: Stripe.PaymentMethodDetailsPaymentRecordUsBankAccount? = nil,
            wechat: JSON? = nil,
            wechatPay: Stripe.PaymentMethodDetailsPaymentRecordWechatPay? = nil,
            wero: JSON? = nil,
            zip: JSON? = nil
        ) {
            self.type = type
            self.achCreditTransfer = achCreditTransfer
            self.achDebit = achDebit
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.billingDetails = billingDetails
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cardPresent = cardPresent
            self.cashapp = cashapp
            self.crypto = crypto
            self.custom = custom
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.interacPresent = interacPresent
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mbWay = mbWay
            self.mobilepay = mobilepay
            self.momo = momo
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
            self.paymentMethod = paymentMethod
            self.paynow = paynow
            self.paypal = paypal
            self.paypay = paypay
            self.payto = payto
            self.pix = pix
            self.promptpay = promptpay
            self.revolutPay = revolutPay
            self.samsungPay = samsungPay
            self.satispay = satispay
            self.scalapay = scalapay
            self.sepaDebit = sepaDebit
            self.sequra = sequra
            self.sofort = sofort
            self.stripeAccount = stripeAccount
            self.sunbit = sunbit
            self.swish = swish
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechat = wechat
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
        }
    }
}
