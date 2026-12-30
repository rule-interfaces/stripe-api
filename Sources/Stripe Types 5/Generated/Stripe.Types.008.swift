public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodConfiguration: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var id: String
        public var isDefault: Bool
        public var livemode: Bool
        public var name: String
        public let object: Stripe.PaymentMethodConfiguration.Object
        public var acssDebit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var affirm: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var afterpayClearpay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var alipay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var alma: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var amazonPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var applePay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var application: String?
        public var auBecsDebit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var bacsDebit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var bancontact: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var billie: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var bizum: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var blik: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var boleto: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var card: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var cartesBancaires: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var cashapp: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var crypto: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var customerBalance: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var eps: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var fpx: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var giropay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var googlePay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var grabpay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var ideal: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var jcb: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var kakaoPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var klarna: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var konbini: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var krCard: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var link: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var mbWay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var mobilepay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var multibanco: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var naverPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var nzBankAccount: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var oxxo: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var p24: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var parent: String?
        public var payByBank: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var payco: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var paynow: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var paypal: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var paypay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var payto: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var pix: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var promptpay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var revolutPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var samsungPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var satispay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var scalapay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var sepaDebit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var sequra: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var sofort: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var sunbit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var swish: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var twint: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var upi: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var usBankAccount: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var wechatPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var wero: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        public var zip: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?

        @inline(never)
        public init(
            active: Bool,
            id: String,
            isDefault: Bool,
            livemode: Bool,
            name: String,
            acssDebit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            affirm: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            afterpayClearpay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            alipay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            alma: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            amazonPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            applePay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            application: String? = nil,
            auBecsDebit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            bacsDebit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            bancontact: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            billie: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            bizum: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            blik: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            boleto: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            card: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            cartesBancaires: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            cashapp: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            crypto: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            customerBalance: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            eps: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            fpx: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            giropay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            googlePay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            grabpay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            ideal: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            jcb: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            kakaoPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            klarna: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            konbini: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            krCard: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            link: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            mbWay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            mobilepay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            multibanco: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            naverPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            nzBankAccount: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            oxxo: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            p24: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            parent: String? = nil,
            payByBank: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            payco: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            paynow: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            paypal: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            paypay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            payto: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            pix: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            promptpay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            revolutPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            samsungPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            satispay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            scalapay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            sepaDebit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            sequra: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            sofort: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            sunbit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            swish: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            twint: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            upi: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            usBankAccount: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            wechatPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            wero: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil,
            zip: Stripe.PaymentMethodConfigResourcePaymentMethodProperties? = nil
        ) {
            self.active = active
            self.id = id
            self.isDefault = isDefault
            self.livemode = livemode
            self.name = name
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.applePay = applePay
            self.application = application
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cartesBancaires = cartesBancaires
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.googlePay = googlePay
            self.grabpay = grabpay
            self.ideal = ideal
            self.jcb = jcb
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
            self.parent = parent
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
            self.sunbit = sunbit
            self.swish = swish
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
            self.object = .paymentMethodConfiguration
        }

        private init(
            active: Bool,
            id: String,
            isDefault: Bool,
            livemode: Bool,
            name: String,
            object: Stripe.PaymentMethodConfiguration.Object,
            acssDebit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            affirm: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            afterpayClearpay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            alipay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            alma: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            amazonPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            applePay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            application: String?,
            auBecsDebit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            bacsDebit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            bancontact: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            billie: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            bizum: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            blik: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            boleto: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            card: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            cartesBancaires: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            cashapp: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            crypto: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            customerBalance: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            eps: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            fpx: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            giropay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            googlePay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            grabpay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            ideal: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            jcb: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            kakaoPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            klarna: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            konbini: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            krCard: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            link: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            mbWay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            mobilepay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            multibanco: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            naverPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            nzBankAccount: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            oxxo: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            p24: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            parent: String?,
            payByBank: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            payco: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            paynow: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            paypal: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            paypay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            payto: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            pix: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            promptpay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            revolutPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            samsungPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            satispay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            scalapay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            sepaDebit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            sequra: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            sofort: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            sunbit: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            swish: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            twint: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            upi: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            usBankAccount: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            wechatPay: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            wero: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?,
            zip: Stripe.PaymentMethodConfigResourcePaymentMethodProperties?
        ) {
            self.active = active
            self.id = id
            self.isDefault = isDefault
            self.livemode = livemode
            self.name = name
            self.object = object
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.applePay = applePay
            self.application = application
            self.auBecsDebit = auBecsDebit
            self.bacsDebit = bacsDebit
            self.bancontact = bancontact
            self.billie = billie
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cartesBancaires = cartesBancaires
            self.cashapp = cashapp
            self.crypto = crypto
            self.customerBalance = customerBalance
            self.eps = eps
            self.fpx = fpx
            self.giropay = giropay
            self.googlePay = googlePay
            self.grabpay = grabpay
            self.ideal = ideal
            self.jcb = jcb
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
            self.parent = parent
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
            self.sunbit = sunbit
            self.swish = swish
            self.twint = twint
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
        }
    }
}

extension Stripe.PaymentMethodConfiguration.Object {
    public var description: String { rawValue }
}

extension Stripe.PaymentMethodConfiguration {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentMethodConfiguration = "payment_method_configuration"
    }
}
