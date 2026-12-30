public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSessionPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var acssDebit: Stripe.CheckoutAcssDebitPaymentMethodOptions?
        public var affirm: Stripe.CheckoutAffirmPaymentMethodOptions?
        public var afterpayClearpay: Stripe.CheckoutAfterpayClearpayPaymentMethodOptions?
        public var alipay: Stripe.CheckoutAlipayPaymentMethodOptions?
        public var alma: Stripe.CheckoutAlmaPaymentMethodOptions?
        public var amazonPay: Stripe.CheckoutAmazonPayPaymentMethodOptions?
        public var auBecsDebit: Stripe.CheckoutAuBecsDebitPaymentMethodOptions?
        public var bacsDebit: Stripe.CheckoutBacsDebitPaymentMethodOptions?
        public var bancontact: Stripe.CheckoutBancontactPaymentMethodOptions?
        public var billie: Stripe.CheckoutBilliePaymentMethodOptions?
        public var boleto: Stripe.CheckoutBoletoPaymentMethodOptions?
        public var card: Stripe.CheckoutCardPaymentMethodOptions?
        public var cashapp: Stripe.CheckoutCashappPaymentMethodOptions?
        public var customerBalance: Stripe.CheckoutCustomerBalancePaymentMethodOptions?
        public var eps: Stripe.CheckoutEpsPaymentMethodOptions?
        public var fpx: Stripe.CheckoutFpxPaymentMethodOptions?
        public var giropay: Stripe.CheckoutGiropayPaymentMethodOptions?
        public var grabpay: Stripe.CheckoutGrabPayPaymentMethodOptions?
        public var ideal: Stripe.CheckoutIdealPaymentMethodOptions?
        public var kakaoPay: Stripe.CheckoutKakaoPayPaymentMethodOptions?
        public var klarna: Stripe.CheckoutKlarnaPaymentMethodOptions?
        public var konbini: Stripe.CheckoutKonbiniPaymentMethodOptions?
        public var krCard: Stripe.CheckoutKrCardPaymentMethodOptions?
        public var link: Stripe.CheckoutLinkPaymentMethodOptions?
        public var mobilepay: Stripe.CheckoutMobilepayPaymentMethodOptions?
        public var multibanco: Stripe.CheckoutMultibancoPaymentMethodOptions?
        public var naverPay: Stripe.CheckoutNaverPayPaymentMethodOptions?
        public var oxxo: Stripe.CheckoutOxxoPaymentMethodOptions?
        public var p24: Stripe.CheckoutP24PaymentMethodOptions?
        public var payco: Stripe.CheckoutPaycoPaymentMethodOptions?
        public var paynow: Stripe.CheckoutPaynowPaymentMethodOptions?
        public var paypal: Stripe.CheckoutPaypalPaymentMethodOptions?
        public var payto: Stripe.CheckoutPaytoPaymentMethodOptions?
        public var pix: Stripe.CheckoutPixPaymentMethodOptions?
        public var revolutPay: Stripe.CheckoutRevolutPayPaymentMethodOptions?
        public var samsungPay: Stripe.CheckoutSamsungPayPaymentMethodOptions?
        public var satispay: Stripe.CheckoutSatispayPaymentMethodOptions?
        public var scalapay: Stripe.CheckoutScalapayPaymentMethodOptions?
        public var sepaDebit: Stripe.CheckoutSepaDebitPaymentMethodOptions?
        public var sequra: Stripe.CheckoutSequraPaymentMethodOptions?
        public var sofort: Stripe.CheckoutSofortPaymentMethodOptions?
        public var sunbit: Stripe.CheckoutSunbitPaymentMethodOptions?
        public var swish: Stripe.CheckoutSwishPaymentMethodOptions?
        public var twint: Stripe.CheckoutTwintPaymentMethodOptions?
        public var upi: Stripe.CheckoutUpiPaymentMethodOptions?
        public var usBankAccount: Stripe.CheckoutUsBankAccountPaymentMethodOptions?
        public var wechatPay: Stripe.CheckoutWechatPayPaymentMethodOptions?

        @inline(never)
        public init(
            acssDebit: Stripe.CheckoutAcssDebitPaymentMethodOptions? = nil,
            affirm: Stripe.CheckoutAffirmPaymentMethodOptions? = nil,
            afterpayClearpay: Stripe.CheckoutAfterpayClearpayPaymentMethodOptions? = nil,
            alipay: Stripe.CheckoutAlipayPaymentMethodOptions? = nil,
            alma: Stripe.CheckoutAlmaPaymentMethodOptions? = nil,
            amazonPay: Stripe.CheckoutAmazonPayPaymentMethodOptions? = nil,
            auBecsDebit: Stripe.CheckoutAuBecsDebitPaymentMethodOptions? = nil,
            bacsDebit: Stripe.CheckoutBacsDebitPaymentMethodOptions? = nil,
            bancontact: Stripe.CheckoutBancontactPaymentMethodOptions? = nil,
            billie: Stripe.CheckoutBilliePaymentMethodOptions? = nil,
            boleto: Stripe.CheckoutBoletoPaymentMethodOptions? = nil,
            card: Stripe.CheckoutCardPaymentMethodOptions? = nil,
            cashapp: Stripe.CheckoutCashappPaymentMethodOptions? = nil,
            customerBalance: Stripe.CheckoutCustomerBalancePaymentMethodOptions? = nil,
            eps: Stripe.CheckoutEpsPaymentMethodOptions? = nil,
            fpx: Stripe.CheckoutFpxPaymentMethodOptions? = nil,
            giropay: Stripe.CheckoutGiropayPaymentMethodOptions? = nil,
            grabpay: Stripe.CheckoutGrabPayPaymentMethodOptions? = nil,
            ideal: Stripe.CheckoutIdealPaymentMethodOptions? = nil,
            kakaoPay: Stripe.CheckoutKakaoPayPaymentMethodOptions? = nil,
            klarna: Stripe.CheckoutKlarnaPaymentMethodOptions? = nil,
            konbini: Stripe.CheckoutKonbiniPaymentMethodOptions? = nil,
            krCard: Stripe.CheckoutKrCardPaymentMethodOptions? = nil,
            link: Stripe.CheckoutLinkPaymentMethodOptions? = nil,
            mobilepay: Stripe.CheckoutMobilepayPaymentMethodOptions? = nil,
            multibanco: Stripe.CheckoutMultibancoPaymentMethodOptions? = nil,
            naverPay: Stripe.CheckoutNaverPayPaymentMethodOptions? = nil,
            oxxo: Stripe.CheckoutOxxoPaymentMethodOptions? = nil,
            p24: Stripe.CheckoutP24PaymentMethodOptions? = nil,
            payco: Stripe.CheckoutPaycoPaymentMethodOptions? = nil,
            paynow: Stripe.CheckoutPaynowPaymentMethodOptions? = nil,
            paypal: Stripe.CheckoutPaypalPaymentMethodOptions? = nil,
            payto: Stripe.CheckoutPaytoPaymentMethodOptions? = nil,
            pix: Stripe.CheckoutPixPaymentMethodOptions? = nil,
            revolutPay: Stripe.CheckoutRevolutPayPaymentMethodOptions? = nil,
            samsungPay: Stripe.CheckoutSamsungPayPaymentMethodOptions? = nil,
            satispay: Stripe.CheckoutSatispayPaymentMethodOptions? = nil,
            scalapay: Stripe.CheckoutScalapayPaymentMethodOptions? = nil,
            sepaDebit: Stripe.CheckoutSepaDebitPaymentMethodOptions? = nil,
            sequra: Stripe.CheckoutSequraPaymentMethodOptions? = nil,
            sofort: Stripe.CheckoutSofortPaymentMethodOptions? = nil,
            sunbit: Stripe.CheckoutSunbitPaymentMethodOptions? = nil,
            swish: Stripe.CheckoutSwishPaymentMethodOptions? = nil,
            twint: Stripe.CheckoutTwintPaymentMethodOptions? = nil,
            upi: Stripe.CheckoutUpiPaymentMethodOptions? = nil,
            usBankAccount: Stripe.CheckoutUsBankAccountPaymentMethodOptions? = nil,
            wechatPay: Stripe.CheckoutWechatPayPaymentMethodOptions? = nil
        ) {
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
            self.boleto = boleto
            self.card = card
            self.cashapp = cashapp
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.grabpay = grabpay
            self.ideal = ideal
            self.kakaoPay = kakaoPay
            self.klarna = klarna
            self.konbini = konbini
            self.krCard = krCard
            self.link = link
            self.mobilepay = mobilepay
            self.multibanco = multibanco
            self.naverPay = naverPay
            self.oxxo = oxxo
            self.p24 = p24
            self.payco = payco
            self.paynow = paynow
            self.paypal = paypal
            self.payto = payto
            self.pix = pix
            self.revolutPay = revolutPay
            self.samsungPay = samsungPay
            self.satispay = satispay
            self.scalapay = scalapay
            self.sepaDebit = sepaDebit
            self.sequra = sequra
            self.sofort = sofort
            self.sunbit = sunbit
            self.swish = swish
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
        }
    }
}
