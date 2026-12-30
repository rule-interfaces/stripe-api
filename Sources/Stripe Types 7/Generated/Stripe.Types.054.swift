public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var achCreditTransfer: Stripe.PaymentMethodDetailsAchCreditTransfer?
        public var achDebit: Stripe.PaymentMethodDetailsAchDebit?
        public var acssDebit: Stripe.PaymentMethodDetailsAcssDebit?
        public var affirm: Stripe.PaymentMethodDetailsAffirm?
        public var afterpayClearpay: Stripe.PaymentMethodDetailsAfterpayClearpay?
        public var alipay: Stripe.PaymentMethodDetailsAlipay?
        public var alma: Stripe.PaymentMethodDetailsAlma?
        public var amazonPay: Stripe.PaymentMethodDetailsAmazonPay?
        public var auBecsDebit: Stripe.PaymentMethodDetailsAuBecsDebit?
        public var bacsDebit: Stripe.PaymentMethodDetailsBacsDebit?
        public var bancontact: Stripe.PaymentMethodDetailsBancontact?
        public var billie: Stripe.PaymentMethodDetailsBillie?
        public var bizum: Stripe.PaymentMethodDetailsBizum?
        public var blik: Stripe.PaymentMethodDetailsBlik?
        public var boleto: Stripe.PaymentMethodDetailsBoleto?
        public var card: Stripe.PaymentMethodDetailsCard?
        public var cardPresent: Stripe.PaymentMethodDetailsCardPresent?
        public var cashapp: Stripe.PaymentMethodDetailsCashapp?
        public var crypto: Stripe.PaymentMethodDetailsCrypto?
        public var customerBalance: JSON?
        public var eps: Stripe.PaymentMethodDetailsEps?
        public var fpx: Stripe.PaymentMethodDetailsFpx?
        public var giropay: Stripe.PaymentMethodDetailsGiropay?
        public var grabpay: Stripe.PaymentMethodDetailsGrabpay?
        public var ideal: Stripe.PaymentMethodDetailsIdeal?
        public var interacPresent: Stripe.PaymentMethodDetailsInteracPresent?
        public var kakaoPay: Stripe.PaymentMethodDetailsKakaoPay?
        public var klarna: Stripe.PaymentMethodDetailsKlarna?
        public var konbini: Stripe.PaymentMethodDetailsKonbini?
        public var krCard: Stripe.PaymentMethodDetailsKrCard?
        public var link: Stripe.PaymentMethodDetailsLink?
        public var mbWay: JSON?
        public var mobilepay: Stripe.PaymentMethodDetailsMobilepay?
        public var multibanco: Stripe.PaymentMethodDetailsMultibanco?
        public var naverPay: Stripe.PaymentMethodDetailsNaverPay?
        public var nzBankAccount: Stripe.PaymentMethodDetailsNzBankAccount?
        public var oxxo: Stripe.PaymentMethodDetailsOxxo?
        public var p24: Stripe.PaymentMethodDetailsP24?
        public var payByBank: JSON?
        public var payco: Stripe.PaymentMethodDetailsPayco?
        public var paynow: Stripe.PaymentMethodDetailsPaynow?
        public var paypal: Stripe.PaymentMethodDetailsPaypal?
        public var paypay: Stripe.PaymentMethodDetailsPaypay?
        public var payto: Stripe.PaymentMethodDetailsPayto?
        public var pix: Stripe.PaymentMethodDetailsPix?
        public var promptpay: Stripe.PaymentMethodDetailsPromptpay?
        public var revolutPay: Stripe.PaymentMethodDetailsRevolutPay?
        public var samsungPay: Stripe.PaymentMethodDetailsSamsungPay?
        public var satispay: Stripe.PaymentMethodDetailsSatispay?
        public var scalapay: Stripe.PaymentMethodDetailsScalapay?
        public var sepaDebit: Stripe.PaymentMethodDetailsSepaDebit?
        public var sequra: Stripe.PaymentMethodDetailsSequra?
        public var sofort: Stripe.PaymentMethodDetailsSofort?
        public var stripeAccount: JSON?
        public var sunbit: Stripe.PaymentMethodDetailsSunbit?
        public var swish: Stripe.PaymentMethodDetailsSwish?
        public var twint: Stripe.PaymentMethodDetailsTwint?
        public var upi: Stripe.PaymentMethodDetailsUpi?
        public var usBankAccount: Stripe.PaymentMethodDetailsUsBankAccount?
        public var wechat: JSON?
        public var wechatPay: Stripe.PaymentMethodDetailsWechatPay?
        public var wero: JSON?
        public var zip: JSON?

        @inline(never)
        public init(
            type: String,
            achCreditTransfer: Stripe.PaymentMethodDetailsAchCreditTransfer? = nil,
            achDebit: Stripe.PaymentMethodDetailsAchDebit? = nil,
            acssDebit: Stripe.PaymentMethodDetailsAcssDebit? = nil,
            affirm: Stripe.PaymentMethodDetailsAffirm? = nil,
            afterpayClearpay: Stripe.PaymentMethodDetailsAfterpayClearpay? = nil,
            alipay: Stripe.PaymentMethodDetailsAlipay? = nil,
            alma: Stripe.PaymentMethodDetailsAlma? = nil,
            amazonPay: Stripe.PaymentMethodDetailsAmazonPay? = nil,
            auBecsDebit: Stripe.PaymentMethodDetailsAuBecsDebit? = nil,
            bacsDebit: Stripe.PaymentMethodDetailsBacsDebit? = nil,
            bancontact: Stripe.PaymentMethodDetailsBancontact? = nil,
            billie: Stripe.PaymentMethodDetailsBillie? = nil,
            bizum: Stripe.PaymentMethodDetailsBizum? = nil,
            blik: Stripe.PaymentMethodDetailsBlik? = nil,
            boleto: Stripe.PaymentMethodDetailsBoleto? = nil,
            card: Stripe.PaymentMethodDetailsCard? = nil,
            cardPresent: Stripe.PaymentMethodDetailsCardPresent? = nil,
            cashapp: Stripe.PaymentMethodDetailsCashapp? = nil,
            crypto: Stripe.PaymentMethodDetailsCrypto? = nil,
            customerBalance: JSON? = nil,
            eps: Stripe.PaymentMethodDetailsEps? = nil,
            fpx: Stripe.PaymentMethodDetailsFpx? = nil,
            giropay: Stripe.PaymentMethodDetailsGiropay? = nil,
            grabpay: Stripe.PaymentMethodDetailsGrabpay? = nil,
            ideal: Stripe.PaymentMethodDetailsIdeal? = nil,
            interacPresent: Stripe.PaymentMethodDetailsInteracPresent? = nil,
            kakaoPay: Stripe.PaymentMethodDetailsKakaoPay? = nil,
            klarna: Stripe.PaymentMethodDetailsKlarna? = nil,
            konbini: Stripe.PaymentMethodDetailsKonbini? = nil,
            krCard: Stripe.PaymentMethodDetailsKrCard? = nil,
            link: Stripe.PaymentMethodDetailsLink? = nil,
            mbWay: JSON? = nil,
            mobilepay: Stripe.PaymentMethodDetailsMobilepay? = nil,
            multibanco: Stripe.PaymentMethodDetailsMultibanco? = nil,
            naverPay: Stripe.PaymentMethodDetailsNaverPay? = nil,
            nzBankAccount: Stripe.PaymentMethodDetailsNzBankAccount? = nil,
            oxxo: Stripe.PaymentMethodDetailsOxxo? = nil,
            p24: Stripe.PaymentMethodDetailsP24? = nil,
            payByBank: JSON? = nil,
            payco: Stripe.PaymentMethodDetailsPayco? = nil,
            paynow: Stripe.PaymentMethodDetailsPaynow? = nil,
            paypal: Stripe.PaymentMethodDetailsPaypal? = nil,
            paypay: Stripe.PaymentMethodDetailsPaypay? = nil,
            payto: Stripe.PaymentMethodDetailsPayto? = nil,
            pix: Stripe.PaymentMethodDetailsPix? = nil,
            promptpay: Stripe.PaymentMethodDetailsPromptpay? = nil,
            revolutPay: Stripe.PaymentMethodDetailsRevolutPay? = nil,
            samsungPay: Stripe.PaymentMethodDetailsSamsungPay? = nil,
            satispay: Stripe.PaymentMethodDetailsSatispay? = nil,
            scalapay: Stripe.PaymentMethodDetailsScalapay? = nil,
            sepaDebit: Stripe.PaymentMethodDetailsSepaDebit? = nil,
            sequra: Stripe.PaymentMethodDetailsSequra? = nil,
            sofort: Stripe.PaymentMethodDetailsSofort? = nil,
            stripeAccount: JSON? = nil,
            sunbit: Stripe.PaymentMethodDetailsSunbit? = nil,
            swish: Stripe.PaymentMethodDetailsSwish? = nil,
            twint: Stripe.PaymentMethodDetailsTwint? = nil,
            upi: Stripe.PaymentMethodDetailsUpi? = nil,
            usBankAccount: Stripe.PaymentMethodDetailsUsBankAccount? = nil,
            wechat: JSON? = nil,
            wechatPay: Stripe.PaymentMethodDetailsWechatPay? = nil,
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
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cardPresent = cardPresent
            self.cashapp = cashapp
            self.crypto = crypto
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
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.nzBankAccount = nzBankAccount
            self.oxxo = oxxo
            self.p24 = p24
            self.payByBank = payByBank
            self.payco = payco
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
