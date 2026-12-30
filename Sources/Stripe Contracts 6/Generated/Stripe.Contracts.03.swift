import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_5

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethodConfigurations: PaymentMethodConfigurations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts6.PaymentMethodConfigurations.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.PaymentMethodConfigurations.Reply.List
            func create(
                _ headers: StripeContracts6.PaymentMethodConfigurations.Request.CreateHeaders,
                _ request: StripeContracts6.PaymentMethodConfigurations.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.PaymentMethodConfiguration
            func get(configuration: String, _ query: StripeContracts6.PaymentMethodConfigurations.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.PaymentMethodConfiguration
            func update(
                configuration: String,
                _ headers: StripeContracts6.PaymentMethodConfigurations.Request.UpdateHeaders,
                _ request: StripeContracts6.PaymentMethodConfigurations.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.PaymentMethodConfiguration
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations: HTTP.Interface {}

extension StripeContracts6.PaymentMethodConfigurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_method_configurations"
        HTTP.Query.form(StripeContracts6.PaymentMethodConfigurations.Request.ListQuery.self)
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_method_configurations"
        HTTP.Header.record(StripeContracts6.PaymentMethodConfigurations.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentMethodConfigurations.Request.Create.self)
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_method_configurations"
        \.configuration
        HTTP.Query.form(StripeContracts6.PaymentMethodConfigurations.Request.GetQuery.self)
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_method_configurations"
        \.configuration
        HTTP.Header.record(StripeContracts6.PaymentMethodConfigurations.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentMethodConfigurations.Request.Update.self)
    }
}

extension StripeContracts6.PaymentMethodConfigurations {
    public enum Request {}
}

extension StripeContracts6.PaymentMethodConfigurations.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var application: Stripe.Change<String>?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(active: Bool? = nil, application: Stripe.Change<String>? = nil, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.active = active
            self.application = application
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var acssDebit: StripeContracts6.PaymentMethodConfigurations.Request.Create.AcssDebit?
        public var affirm: StripeContracts6.PaymentMethodConfigurations.Request.Create.Affirm?
        public var afterpayClearpay: StripeContracts6.PaymentMethodConfigurations.Request.Create.AfterpayClearpay?
        public var alipay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alipay?
        public var alma: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alma?
        public var amazonPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.AmazonPay?
        public var applePay: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePay?
        public var applePayLater: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePayLater?
        public var auBecsDebit: StripeContracts6.PaymentMethodConfigurations.Request.Create.AuBecsDebit?
        public var bacsDebit: StripeContracts6.PaymentMethodConfigurations.Request.Create.BacsDebit?
        public var bancontact: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bancontact?
        public var billie: StripeContracts6.PaymentMethodConfigurations.Request.Create.Billie?
        public var bizum: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bizum?
        public var blik: StripeContracts6.PaymentMethodConfigurations.Request.Create.Blik?
        public var boleto: StripeContracts6.PaymentMethodConfigurations.Request.Create.Boleto?
        public var card: StripeContracts6.PaymentMethodConfigurations.Request.Create.Card?
        public var cartesBancaires: StripeContracts6.PaymentMethodConfigurations.Request.Create.CartesBancaires?
        public var cashapp: StripeContracts6.PaymentMethodConfigurations.Request.Create.Cashapp?
        public var crypto: StripeContracts6.PaymentMethodConfigurations.Request.Create.Crypto?
        public var customerBalance: StripeContracts6.PaymentMethodConfigurations.Request.Create.CustomerBalance?
        public var eps: StripeContracts6.PaymentMethodConfigurations.Request.Create.Eps?
        public var expand: [String]?
        public var fpx: StripeContracts6.PaymentMethodConfigurations.Request.Create.Fpx?
        public var frMealVoucherConecs: StripeContracts6.PaymentMethodConfigurations.Request.Create.FrMealVoucherConecs?
        public var giropay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Giropay?
        public var googlePay: StripeContracts6.PaymentMethodConfigurations.Request.Create.GooglePay?
        public var grabpay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Grabpay?
        public var ideal: StripeContracts6.PaymentMethodConfigurations.Request.Create.Ideal?
        public var jcb: StripeContracts6.PaymentMethodConfigurations.Request.Create.Jcb?
        public var kakaoPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.KakaoPay?
        public var klarna: StripeContracts6.PaymentMethodConfigurations.Request.Create.Klarna?
        public var konbini: StripeContracts6.PaymentMethodConfigurations.Request.Create.Konbini?
        public var krCard: StripeContracts6.PaymentMethodConfigurations.Request.Create.KrCard?
        public var link: StripeContracts6.PaymentMethodConfigurations.Request.Create.Link?
        public var mbWay: StripeContracts6.PaymentMethodConfigurations.Request.Create.MbWay?
        public var mobilepay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Mobilepay?
        public var multibanco: StripeContracts6.PaymentMethodConfigurations.Request.Create.Multibanco?
        public var name: String?
        public var naverPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.NaverPay?
        public var nzBankAccount: StripeContracts6.PaymentMethodConfigurations.Request.Create.NzBankAccount?
        public var oxxo: StripeContracts6.PaymentMethodConfigurations.Request.Create.Oxxo?
        public var p24: StripeContracts6.PaymentMethodConfigurations.Request.Create.P24?
        public var parent: String?
        public var payByBank: StripeContracts6.PaymentMethodConfigurations.Request.Create.PayByBank?
        public var payco: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payco?
        public var paynow: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paynow?
        public var paypal: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypal?
        public var paypay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypay?
        public var payto: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payto?
        public var pix: StripeContracts6.PaymentMethodConfigurations.Request.Create.Pix?
        public var promptpay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Promptpay?
        public var revolutPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.RevolutPay?
        public var samsungPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.SamsungPay?
        public var satispay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Satispay?
        public var scalapay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Scalapay?
        public var sepaDebit: StripeContracts6.PaymentMethodConfigurations.Request.Create.SepaDebit?
        public var sequra: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sequra?
        public var sofort: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sofort?
        public var sunbit: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sunbit?
        public var swish: StripeContracts6.PaymentMethodConfigurations.Request.Create.Swish?
        public var twint: StripeContracts6.PaymentMethodConfigurations.Request.Create.Twint?
        public var upi: StripeContracts6.PaymentMethodConfigurations.Request.Create.Upi?
        public var usBankAccount: StripeContracts6.PaymentMethodConfigurations.Request.Create.UsBankAccount?
        public var wechatPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.WechatPay?
        public var wero: StripeContracts6.PaymentMethodConfigurations.Request.Create.Wero?
        public var zip: StripeContracts6.PaymentMethodConfigurations.Request.Create.Zip?

        @inline(never)
        public init(
            acssDebit: StripeContracts6.PaymentMethodConfigurations.Request.Create.AcssDebit? = nil,
            affirm: StripeContracts6.PaymentMethodConfigurations.Request.Create.Affirm? = nil,
            afterpayClearpay: StripeContracts6.PaymentMethodConfigurations.Request.Create.AfterpayClearpay? = nil,
            alipay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alipay? = nil,
            alma: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alma? = nil,
            amazonPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.AmazonPay? = nil,
            applePay: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePay? = nil,
            applePayLater: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePayLater? = nil,
            auBecsDebit: StripeContracts6.PaymentMethodConfigurations.Request.Create.AuBecsDebit? = nil,
            bacsDebit: StripeContracts6.PaymentMethodConfigurations.Request.Create.BacsDebit? = nil,
            bancontact: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bancontact? = nil,
            billie: StripeContracts6.PaymentMethodConfigurations.Request.Create.Billie? = nil,
            bizum: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bizum? = nil,
            blik: StripeContracts6.PaymentMethodConfigurations.Request.Create.Blik? = nil,
            boleto: StripeContracts6.PaymentMethodConfigurations.Request.Create.Boleto? = nil,
            card: StripeContracts6.PaymentMethodConfigurations.Request.Create.Card? = nil,
            cartesBancaires: StripeContracts6.PaymentMethodConfigurations.Request.Create.CartesBancaires? = nil,
            cashapp: StripeContracts6.PaymentMethodConfigurations.Request.Create.Cashapp? = nil,
            crypto: StripeContracts6.PaymentMethodConfigurations.Request.Create.Crypto? = nil,
            customerBalance: StripeContracts6.PaymentMethodConfigurations.Request.Create.CustomerBalance? = nil,
            eps: StripeContracts6.PaymentMethodConfigurations.Request.Create.Eps? = nil,
            expand: [String]? = nil,
            fpx: StripeContracts6.PaymentMethodConfigurations.Request.Create.Fpx? = nil,
            frMealVoucherConecs: StripeContracts6.PaymentMethodConfigurations.Request.Create.FrMealVoucherConecs? = nil,
            giropay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Giropay? = nil,
            googlePay: StripeContracts6.PaymentMethodConfigurations.Request.Create.GooglePay? = nil,
            grabpay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Grabpay? = nil,
            ideal: StripeContracts6.PaymentMethodConfigurations.Request.Create.Ideal? = nil,
            jcb: StripeContracts6.PaymentMethodConfigurations.Request.Create.Jcb? = nil,
            kakaoPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.KakaoPay? = nil,
            klarna: StripeContracts6.PaymentMethodConfigurations.Request.Create.Klarna? = nil,
            konbini: StripeContracts6.PaymentMethodConfigurations.Request.Create.Konbini? = nil,
            krCard: StripeContracts6.PaymentMethodConfigurations.Request.Create.KrCard? = nil,
            link: StripeContracts6.PaymentMethodConfigurations.Request.Create.Link? = nil,
            mbWay: StripeContracts6.PaymentMethodConfigurations.Request.Create.MbWay? = nil,
            mobilepay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Mobilepay? = nil,
            multibanco: StripeContracts6.PaymentMethodConfigurations.Request.Create.Multibanco? = nil,
            name: String? = nil,
            naverPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.NaverPay? = nil,
            nzBankAccount: StripeContracts6.PaymentMethodConfigurations.Request.Create.NzBankAccount? = nil,
            oxxo: StripeContracts6.PaymentMethodConfigurations.Request.Create.Oxxo? = nil,
            p24: StripeContracts6.PaymentMethodConfigurations.Request.Create.P24? = nil,
            parent: String? = nil,
            payByBank: StripeContracts6.PaymentMethodConfigurations.Request.Create.PayByBank? = nil,
            payco: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payco? = nil,
            paynow: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paynow? = nil,
            paypal: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypal? = nil,
            paypay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypay? = nil,
            payto: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payto? = nil,
            pix: StripeContracts6.PaymentMethodConfigurations.Request.Create.Pix? = nil,
            promptpay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Promptpay? = nil,
            revolutPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.RevolutPay? = nil,
            samsungPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.SamsungPay? = nil,
            satispay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Satispay? = nil,
            scalapay: StripeContracts6.PaymentMethodConfigurations.Request.Create.Scalapay? = nil,
            sepaDebit: StripeContracts6.PaymentMethodConfigurations.Request.Create.SepaDebit? = nil,
            sequra: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sequra? = nil,
            sofort: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sofort? = nil,
            sunbit: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sunbit? = nil,
            swish: StripeContracts6.PaymentMethodConfigurations.Request.Create.Swish? = nil,
            twint: StripeContracts6.PaymentMethodConfigurations.Request.Create.Twint? = nil,
            upi: StripeContracts6.PaymentMethodConfigurations.Request.Create.Upi? = nil,
            usBankAccount: StripeContracts6.PaymentMethodConfigurations.Request.Create.UsBankAccount? = nil,
            wechatPay: StripeContracts6.PaymentMethodConfigurations.Request.Create.WechatPay? = nil,
            wero: StripeContracts6.PaymentMethodConfigurations.Request.Create.Wero? = nil,
            zip: StripeContracts6.PaymentMethodConfigurations.Request.Create.Zip? = nil
        ) {
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.applePay = applePay
            self.applePayLater = applePayLater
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
            self.expand = expand
            self.fpx = fpx
            self.frMealVoucherConecs = frMealVoucherConecs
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
            self.name = name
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

extension StripeContracts6.PaymentMethodConfigurations.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var acssDebit: StripeContracts6.PaymentMethodConfigurations.Request.Update.AcssDebit?
        public var active: Bool?
        public var affirm: StripeContracts6.PaymentMethodConfigurations.Request.Update.Affirm?
        public var afterpayClearpay: StripeContracts6.PaymentMethodConfigurations.Request.Update.AfterpayClearpay?
        public var alipay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Alipay?
        public var alma: StripeContracts6.PaymentMethodConfigurations.Request.Update.Alma?
        public var amazonPay: StripeContracts6.PaymentMethodConfigurations.Request.Update.AmazonPay?
        public var applePay: StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePay?
        public var applePayLater: StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePayLater?
        public var auBecsDebit: StripeContracts6.PaymentMethodConfigurations.Request.Update.AuBecsDebit?
        public var bacsDebit: StripeContracts6.PaymentMethodConfigurations.Request.Update.BacsDebit?
        public var bancontact: StripeContracts6.PaymentMethodConfigurations.Request.Update.Bancontact?
        public var billie: StripeContracts6.PaymentMethodConfigurations.Request.Update.Billie?
        public var bizum: StripeContracts6.PaymentMethodConfigurations.Request.Update.Bizum?
        public var blik: StripeContracts6.PaymentMethodConfigurations.Request.Update.Blik?
        public var boleto: StripeContracts6.PaymentMethodConfigurations.Request.Update.Boleto?
        public var card: StripeContracts6.PaymentMethodConfigurations.Request.Update.Card?
        public var cartesBancaires: StripeContracts6.PaymentMethodConfigurations.Request.Update.CartesBancaires?
        public var cashapp: StripeContracts6.PaymentMethodConfigurations.Request.Update.Cashapp?
        public var crypto: StripeContracts6.PaymentMethodConfigurations.Request.Update.Crypto?
        public var customerBalance: StripeContracts6.PaymentMethodConfigurations.Request.Update.CustomerBalance?
        public var eps: StripeContracts6.PaymentMethodConfigurations.Request.Update.Eps?
        public var expand: [String]?
        public var fpx: StripeContracts6.PaymentMethodConfigurations.Request.Update.Fpx?
        public var frMealVoucherConecs: StripeContracts6.PaymentMethodConfigurations.Request.Update.FrMealVoucherConecs?
        public var giropay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Giropay?
        public var googlePay: StripeContracts6.PaymentMethodConfigurations.Request.Update.GooglePay?
        public var grabpay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Grabpay?
        public var ideal: StripeContracts6.PaymentMethodConfigurations.Request.Update.Ideal?
        public var jcb: StripeContracts6.PaymentMethodConfigurations.Request.Update.Jcb?
        public var kakaoPay: StripeContracts6.PaymentMethodConfigurations.Request.Update.KakaoPay?
        public var klarna: StripeContracts6.PaymentMethodConfigurations.Request.Update.Klarna?
        public var konbini: StripeContracts6.PaymentMethodConfigurations.Request.Update.Konbini?
        public var krCard: StripeContracts6.PaymentMethodConfigurations.Request.Update.KrCard?
        public var link: StripeContracts6.PaymentMethodConfigurations.Request.Update.Link?
        public var mbWay: StripeContracts6.PaymentMethodConfigurations.Request.Update.MbWay?
        public var mobilepay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Mobilepay?
        public var multibanco: StripeContracts6.PaymentMethodConfigurations.Request.Update.Multibanco?
        public var name: String?
        public var naverPay: StripeContracts6.PaymentMethodConfigurations.Request.Update.NaverPay?
        public var nzBankAccount: StripeContracts6.PaymentMethodConfigurations.Request.Update.NzBankAccount?
        public var oxxo: StripeContracts6.PaymentMethodConfigurations.Request.Update.Oxxo?
        public var p24: StripeContracts6.PaymentMethodConfigurations.Request.Update.P24?
        public var payByBank: StripeContracts6.PaymentMethodConfigurations.Request.Update.PayByBank?
        public var payco: StripeContracts6.PaymentMethodConfigurations.Request.Update.Payco?
        public var paynow: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paynow?
        public var paypal: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypal?
        public var paypay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypay?
        public var payto: StripeContracts6.PaymentMethodConfigurations.Request.Update.Payto?
        public var pix: StripeContracts6.PaymentMethodConfigurations.Request.Update.Pix?
        public var promptpay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Promptpay?
        public var revolutPay: StripeContracts6.PaymentMethodConfigurations.Request.Update.RevolutPay?
        public var samsungPay: StripeContracts6.PaymentMethodConfigurations.Request.Update.SamsungPay?
        public var satispay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Satispay?
        public var scalapay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Scalapay?
        public var sepaDebit: StripeContracts6.PaymentMethodConfigurations.Request.Update.SepaDebit?
        public var sequra: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sequra?
        public var sofort: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sofort?
        public var sunbit: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sunbit?
        public var swish: StripeContracts6.PaymentMethodConfigurations.Request.Update.Swish?
        public var twint: StripeContracts6.PaymentMethodConfigurations.Request.Update.Twint?
        public var upi: StripeContracts6.PaymentMethodConfigurations.Request.Update.Upi?
        public var usBankAccount: StripeContracts6.PaymentMethodConfigurations.Request.Update.UsBankAccount?
        public var wechatPay: StripeContracts6.PaymentMethodConfigurations.Request.Update.WechatPay?
        public var wero: StripeContracts6.PaymentMethodConfigurations.Request.Update.Wero?
        public var zip: StripeContracts6.PaymentMethodConfigurations.Request.Update.Zip?

        @inline(never)
        public init(
            acssDebit: StripeContracts6.PaymentMethodConfigurations.Request.Update.AcssDebit? = nil,
            active: Bool? = nil,
            affirm: StripeContracts6.PaymentMethodConfigurations.Request.Update.Affirm? = nil,
            afterpayClearpay: StripeContracts6.PaymentMethodConfigurations.Request.Update.AfterpayClearpay? = nil,
            alipay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Alipay? = nil,
            alma: StripeContracts6.PaymentMethodConfigurations.Request.Update.Alma? = nil,
            amazonPay: StripeContracts6.PaymentMethodConfigurations.Request.Update.AmazonPay? = nil,
            applePay: StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePay? = nil,
            applePayLater: StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePayLater? = nil,
            auBecsDebit: StripeContracts6.PaymentMethodConfigurations.Request.Update.AuBecsDebit? = nil,
            bacsDebit: StripeContracts6.PaymentMethodConfigurations.Request.Update.BacsDebit? = nil,
            bancontact: StripeContracts6.PaymentMethodConfigurations.Request.Update.Bancontact? = nil,
            billie: StripeContracts6.PaymentMethodConfigurations.Request.Update.Billie? = nil,
            bizum: StripeContracts6.PaymentMethodConfigurations.Request.Update.Bizum? = nil,
            blik: StripeContracts6.PaymentMethodConfigurations.Request.Update.Blik? = nil,
            boleto: StripeContracts6.PaymentMethodConfigurations.Request.Update.Boleto? = nil,
            card: StripeContracts6.PaymentMethodConfigurations.Request.Update.Card? = nil,
            cartesBancaires: StripeContracts6.PaymentMethodConfigurations.Request.Update.CartesBancaires? = nil,
            cashapp: StripeContracts6.PaymentMethodConfigurations.Request.Update.Cashapp? = nil,
            crypto: StripeContracts6.PaymentMethodConfigurations.Request.Update.Crypto? = nil,
            customerBalance: StripeContracts6.PaymentMethodConfigurations.Request.Update.CustomerBalance? = nil,
            eps: StripeContracts6.PaymentMethodConfigurations.Request.Update.Eps? = nil,
            expand: [String]? = nil,
            fpx: StripeContracts6.PaymentMethodConfigurations.Request.Update.Fpx? = nil,
            frMealVoucherConecs: StripeContracts6.PaymentMethodConfigurations.Request.Update.FrMealVoucherConecs? = nil,
            giropay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Giropay? = nil,
            googlePay: StripeContracts6.PaymentMethodConfigurations.Request.Update.GooglePay? = nil,
            grabpay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Grabpay? = nil,
            ideal: StripeContracts6.PaymentMethodConfigurations.Request.Update.Ideal? = nil,
            jcb: StripeContracts6.PaymentMethodConfigurations.Request.Update.Jcb? = nil,
            kakaoPay: StripeContracts6.PaymentMethodConfigurations.Request.Update.KakaoPay? = nil,
            klarna: StripeContracts6.PaymentMethodConfigurations.Request.Update.Klarna? = nil,
            konbini: StripeContracts6.PaymentMethodConfigurations.Request.Update.Konbini? = nil,
            krCard: StripeContracts6.PaymentMethodConfigurations.Request.Update.KrCard? = nil,
            link: StripeContracts6.PaymentMethodConfigurations.Request.Update.Link? = nil,
            mbWay: StripeContracts6.PaymentMethodConfigurations.Request.Update.MbWay? = nil,
            mobilepay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Mobilepay? = nil,
            multibanco: StripeContracts6.PaymentMethodConfigurations.Request.Update.Multibanco? = nil,
            name: String? = nil,
            naverPay: StripeContracts6.PaymentMethodConfigurations.Request.Update.NaverPay? = nil,
            nzBankAccount: StripeContracts6.PaymentMethodConfigurations.Request.Update.NzBankAccount? = nil,
            oxxo: StripeContracts6.PaymentMethodConfigurations.Request.Update.Oxxo? = nil,
            p24: StripeContracts6.PaymentMethodConfigurations.Request.Update.P24? = nil,
            payByBank: StripeContracts6.PaymentMethodConfigurations.Request.Update.PayByBank? = nil,
            payco: StripeContracts6.PaymentMethodConfigurations.Request.Update.Payco? = nil,
            paynow: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paynow? = nil,
            paypal: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypal? = nil,
            paypay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypay? = nil,
            payto: StripeContracts6.PaymentMethodConfigurations.Request.Update.Payto? = nil,
            pix: StripeContracts6.PaymentMethodConfigurations.Request.Update.Pix? = nil,
            promptpay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Promptpay? = nil,
            revolutPay: StripeContracts6.PaymentMethodConfigurations.Request.Update.RevolutPay? = nil,
            samsungPay: StripeContracts6.PaymentMethodConfigurations.Request.Update.SamsungPay? = nil,
            satispay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Satispay? = nil,
            scalapay: StripeContracts6.PaymentMethodConfigurations.Request.Update.Scalapay? = nil,
            sepaDebit: StripeContracts6.PaymentMethodConfigurations.Request.Update.SepaDebit? = nil,
            sequra: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sequra? = nil,
            sofort: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sofort? = nil,
            sunbit: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sunbit? = nil,
            swish: StripeContracts6.PaymentMethodConfigurations.Request.Update.Swish? = nil,
            twint: StripeContracts6.PaymentMethodConfigurations.Request.Update.Twint? = nil,
            upi: StripeContracts6.PaymentMethodConfigurations.Request.Update.Upi? = nil,
            usBankAccount: StripeContracts6.PaymentMethodConfigurations.Request.Update.UsBankAccount? = nil,
            wechatPay: StripeContracts6.PaymentMethodConfigurations.Request.Update.WechatPay? = nil,
            wero: StripeContracts6.PaymentMethodConfigurations.Request.Update.Wero? = nil,
            zip: StripeContracts6.PaymentMethodConfigurations.Request.Update.Zip? = nil
        ) {
            self.acssDebit = acssDebit
            self.active = active
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.alma = alma
            self.amazonPay = amazonPay
            self.applePay = applePay
            self.applePayLater = applePayLater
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
            self.expand = expand
            self.fpx = fpx
            self.frMealVoucherConecs = frMealVoucherConecs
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
            self.name = name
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

extension StripeContracts6.PaymentMethodConfigurations {
    public enum Reply {}
}

extension StripeContracts6.PaymentMethodConfigurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PaymentMethodConfiguration]
        public var hasMore: Bool
        public let object: StripeContracts6.PaymentMethodConfigurations.Reply.List.Object
        public var url: String

        public init(data: [Stripe.PaymentMethodConfiguration], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.PaymentMethodConfiguration], hasMore: Bool, object: StripeContracts6.PaymentMethodConfigurations.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.AcssDebit.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.AcssDebit.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.AcssDebit {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AcssDebit.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AcssDebit.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Affirm.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Affirm.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Affirm {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Affirm.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Affirm.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.AfterpayClearpay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.AfterpayClearpay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.AfterpayClearpay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AfterpayClearpay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AfterpayClearpay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Alipay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Alipay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Alipay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alipay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alipay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Alma.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Alma.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Alma {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alma.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alma.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.AmazonPay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.AmazonPay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.AmazonPay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AmazonPay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AmazonPay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePayLater.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePayLater.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePayLater {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePayLater.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePayLater.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.AuBecsDebit.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.AuBecsDebit.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.AuBecsDebit {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AuBecsDebit.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AuBecsDebit.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.BacsDebit.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.BacsDebit.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.BacsDebit {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.BacsDebit.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.BacsDebit.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Bancontact.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Bancontact.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Bancontact {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bancontact.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bancontact.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Billie.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Billie.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Billie {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Billie.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Billie.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Bizum.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Bizum.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Bizum {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bizum.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bizum.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Blik.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Blik.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Blik {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Blik.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Blik.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Boleto.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Boleto.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Boleto {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Boleto.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Boleto.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Card.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Card.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Card {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Card.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Card.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.CartesBancaires.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.CartesBancaires.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.CartesBancaires {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.CartesBancaires.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.CartesBancaires.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Cashapp.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Cashapp.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Cashapp {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Cashapp.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Cashapp.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Crypto.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Crypto.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Crypto {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Crypto.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Crypto.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.CustomerBalance.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.CustomerBalance.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.CustomerBalance {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.CustomerBalance.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.CustomerBalance.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Eps.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Eps.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Eps {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Eps.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Eps.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Fpx.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Fpx.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Fpx {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Fpx.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Fpx.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.FrMealVoucherConecs.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.FrMealVoucherConecs.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.FrMealVoucherConecs {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.FrMealVoucherConecs.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.FrMealVoucherConecs.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Giropay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Giropay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Giropay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Giropay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Giropay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.GooglePay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.GooglePay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.GooglePay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.GooglePay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.GooglePay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Grabpay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Grabpay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Grabpay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Grabpay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Grabpay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Ideal.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Ideal.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Ideal {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Ideal.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Ideal.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Jcb.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Jcb.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Jcb {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Jcb.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Jcb.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.KakaoPay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.KakaoPay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.KakaoPay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.KakaoPay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.KakaoPay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Klarna.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Klarna.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Klarna {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Klarna.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Klarna.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Konbini.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Konbini.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Konbini {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Konbini.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Konbini.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.KrCard.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.KrCard.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.KrCard {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.KrCard.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.KrCard.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Link.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Link.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Link {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Link.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Link.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.MbWay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.MbWay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.MbWay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.MbWay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.MbWay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Mobilepay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Mobilepay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Mobilepay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Mobilepay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Mobilepay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Multibanco.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Multibanco.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Multibanco {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Multibanco.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Multibanco.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.NaverPay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.NaverPay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.NaverPay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.NaverPay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.NaverPay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.NzBankAccount.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.NzBankAccount.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.NzBankAccount {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.NzBankAccount.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.NzBankAccount.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Oxxo.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Oxxo.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Oxxo {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Oxxo.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Oxxo.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.P24.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.P24.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.P24 {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.P24.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.P24.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.PayByBank.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.PayByBank.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.PayByBank {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.PayByBank.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.PayByBank.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Payco.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Payco.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Payco {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payco.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payco.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Paynow.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Paynow.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Paynow {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paynow.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paynow.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypal.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypal.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypal {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypal.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypal.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Payto.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Payto.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Payto {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payto.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payto.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Pix.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Pix.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Pix {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Pix.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Pix.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Promptpay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Promptpay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Promptpay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Promptpay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Promptpay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.RevolutPay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.RevolutPay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.RevolutPay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.RevolutPay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.RevolutPay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.SamsungPay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.SamsungPay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.SamsungPay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.SamsungPay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.SamsungPay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Satispay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Satispay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Satispay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Satispay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Satispay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Scalapay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Scalapay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Scalapay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Scalapay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Scalapay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.SepaDebit.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.SepaDebit.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.SepaDebit {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.SepaDebit.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.SepaDebit.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Sequra.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Sequra.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Sequra {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sequra.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sequra.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Sofort.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Sofort.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Sofort {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sofort.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sofort.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Sunbit.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Sunbit.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Sunbit {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sunbit.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sunbit.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Swish.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Swish.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Swish {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Swish.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Swish.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Twint.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Twint.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Twint {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Twint.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Twint.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Upi.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Upi.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Upi {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Upi.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Upi.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.UsBankAccount.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.UsBankAccount.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.UsBankAccount {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.UsBankAccount.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.UsBankAccount.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.WechatPay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.WechatPay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.WechatPay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.WechatPay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.WechatPay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Wero.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Wero.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Wero {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Wero.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Wero.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Zip.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Zip.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create.Zip {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Zip.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Zip.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AcssDebit.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AcssDebit.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Affirm: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Affirm.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Affirm.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct AfterpayClearpay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AfterpayClearpay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AfterpayClearpay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Alipay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alipay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alipay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Alma: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alma.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Alma.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct AmazonPay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AmazonPay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AmazonPay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct ApplePay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct ApplePayLater: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePayLater.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.ApplePayLater.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AuBecsDebit.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.AuBecsDebit.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.BacsDebit.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.BacsDebit.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Bancontact: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bancontact.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bancontact.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Billie: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Billie.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Billie.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Bizum: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bizum.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Bizum.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Blik: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Blik.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Blik.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Boleto.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Boleto.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Card.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Card.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct CartesBancaires: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.CartesBancaires.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.CartesBancaires.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Cashapp: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Cashapp.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Cashapp.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Crypto: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Crypto.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Crypto.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct CustomerBalance: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.CustomerBalance.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.CustomerBalance.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Eps.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Eps.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Fpx.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Fpx.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct FrMealVoucherConecs: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.FrMealVoucherConecs.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.FrMealVoucherConecs.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Giropay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Giropay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Giropay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct GooglePay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.GooglePay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.GooglePay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Grabpay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Grabpay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Grabpay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Ideal.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Ideal.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Jcb: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Jcb.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Jcb.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct KakaoPay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.KakaoPay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.KakaoPay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Klarna.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Klarna.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Konbini: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Konbini.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Konbini.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct KrCard: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.KrCard.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.KrCard.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Link: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Link.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Link.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct MbWay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.MbWay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.MbWay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Mobilepay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Mobilepay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Mobilepay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Multibanco: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Multibanco.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Multibanco.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.NaverPay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.NaverPay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct NzBankAccount: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.NzBankAccount.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.NzBankAccount.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Oxxo: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Oxxo.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Oxxo.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.P24.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.P24.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct PayByBank: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.PayByBank.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.PayByBank.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Payco: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payco.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payco.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Paynow: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paynow.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paynow.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypal.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypal.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Paypay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Paypay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payto.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Payto.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Pix.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Pix.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Promptpay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Promptpay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Promptpay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct RevolutPay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.RevolutPay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.RevolutPay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct SamsungPay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.SamsungPay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.SamsungPay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Satispay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Satispay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Satispay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Scalapay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Scalapay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Scalapay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.SepaDebit.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.SepaDebit.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Sequra: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sequra.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sequra.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sofort.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sofort.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Sunbit: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sunbit.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Sunbit.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Swish: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Swish.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Swish.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Twint: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Twint.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Twint.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Upi.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Upi.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.UsBankAccount.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.UsBankAccount.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct WechatPay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.WechatPay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.WechatPay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Wero: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Wero.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Wero.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Create {
    @Form(keys: .snake)
    public struct Zip: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Zip.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Create.Zip.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.AcssDebit.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.AcssDebit.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.AcssDebit {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AcssDebit.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AcssDebit.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Affirm.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Affirm.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Affirm {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Affirm.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Affirm.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.AfterpayClearpay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.AfterpayClearpay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.AfterpayClearpay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AfterpayClearpay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AfterpayClearpay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Alipay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Alipay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Alipay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Alipay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Alipay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Alma.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Alma.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Alma {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Alma.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Alma.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.AmazonPay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.AmazonPay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.AmazonPay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AmazonPay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AmazonPay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePayLater.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePayLater.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePayLater {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePayLater.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePayLater.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.AuBecsDebit.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.AuBecsDebit.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.AuBecsDebit {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AuBecsDebit.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AuBecsDebit.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.BacsDebit.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.BacsDebit.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.BacsDebit {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.BacsDebit.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.BacsDebit.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Bancontact.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Bancontact.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Bancontact {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Bancontact.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Bancontact.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Billie.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Billie.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Billie {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Billie.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Billie.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Bizum.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Bizum.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Bizum {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Bizum.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Bizum.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Blik.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Blik.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Blik {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Blik.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Blik.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Boleto.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Boleto.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Boleto {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Boleto.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Boleto.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Card.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Card.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Card {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Card.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Card.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.CartesBancaires.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.CartesBancaires.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.CartesBancaires {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.CartesBancaires.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.CartesBancaires.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Cashapp.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Cashapp.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Cashapp {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Cashapp.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Cashapp.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Crypto.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Crypto.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Crypto {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Crypto.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Crypto.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.CustomerBalance.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.CustomerBalance.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.CustomerBalance {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.CustomerBalance.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.CustomerBalance.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Eps.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Eps.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Eps {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Eps.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Eps.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Fpx.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Fpx.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Fpx {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Fpx.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Fpx.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.FrMealVoucherConecs.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.FrMealVoucherConecs.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.FrMealVoucherConecs {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.FrMealVoucherConecs.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.FrMealVoucherConecs.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Giropay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Giropay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Giropay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Giropay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Giropay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.GooglePay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.GooglePay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.GooglePay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.GooglePay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.GooglePay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Grabpay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Grabpay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Grabpay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Grabpay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Grabpay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Ideal.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Ideal.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Ideal {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Ideal.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Ideal.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Jcb.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Jcb.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Jcb {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Jcb.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Jcb.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.KakaoPay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.KakaoPay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.KakaoPay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.KakaoPay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.KakaoPay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Klarna.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Klarna.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Klarna {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Klarna.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Klarna.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Konbini.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Konbini.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Konbini {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Konbini.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Konbini.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.KrCard.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.KrCard.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.KrCard {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.KrCard.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.KrCard.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Link.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Link.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Link {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Link.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Link.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.MbWay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.MbWay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.MbWay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.MbWay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.MbWay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Mobilepay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Mobilepay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Mobilepay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Mobilepay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Mobilepay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Multibanco.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Multibanco.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Multibanco {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Multibanco.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Multibanco.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.NaverPay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.NaverPay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.NaverPay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.NaverPay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.NaverPay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.NzBankAccount.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.NzBankAccount.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.NzBankAccount {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.NzBankAccount.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.NzBankAccount.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Oxxo.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Oxxo.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Oxxo {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Oxxo.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Oxxo.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.P24.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.P24.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.P24 {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.P24.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.P24.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.PayByBank.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.PayByBank.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.PayByBank {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.PayByBank.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.PayByBank.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Payco.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Payco.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Payco {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Payco.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Payco.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Paynow.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Paynow.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Paynow {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paynow.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paynow.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypal.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypal.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypal {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypal.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypal.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Payto.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Payto.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Payto {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Payto.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Payto.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Pix.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Pix.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Pix {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Pix.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Pix.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Promptpay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Promptpay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Promptpay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Promptpay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Promptpay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.RevolutPay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.RevolutPay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.RevolutPay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.RevolutPay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.RevolutPay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.SamsungPay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.SamsungPay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.SamsungPay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.SamsungPay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.SamsungPay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Satispay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Satispay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Satispay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Satispay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Satispay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Scalapay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Scalapay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Scalapay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Scalapay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Scalapay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.SepaDebit.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.SepaDebit.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.SepaDebit {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.SepaDebit.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.SepaDebit.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Sequra.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Sequra.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Sequra {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sequra.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sequra.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Sofort.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Sofort.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Sofort {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sofort.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sofort.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Sunbit.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Sunbit.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Sunbit {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sunbit.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sunbit.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Swish.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Swish.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Swish {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Swish.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Swish.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Twint.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Twint.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Twint {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Twint.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Twint.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Upi.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Upi.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Upi {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Upi.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Upi.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.UsBankAccount.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.UsBankAccount.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.UsBankAccount {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.UsBankAccount.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.UsBankAccount.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.WechatPay.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.WechatPay.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.WechatPay {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.WechatPay.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.WechatPay.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Wero.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Wero.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Wero {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Wero.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Wero.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Zip.DisplayPreference.Preference {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Zip.DisplayPreference {
    public enum Preference: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case off
        case on
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update.Zip {
    @Form(keys: .snake)
    public struct DisplayPreference: Hashable, Sendable, Form.Coded {
        public var preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Zip.DisplayPreference.Preference?

        public init(preference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Zip.DisplayPreference.Preference? = nil) {
            self.preference = preference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AcssDebit.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AcssDebit.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Affirm: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Affirm.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Affirm.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct AfterpayClearpay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AfterpayClearpay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AfterpayClearpay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Alipay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Alipay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Alipay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Alma: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Alma.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Alma.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct AmazonPay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AmazonPay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AmazonPay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct ApplePay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct ApplePayLater: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePayLater.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.ApplePayLater.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AuBecsDebit.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.AuBecsDebit.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.BacsDebit.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.BacsDebit.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Bancontact: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Bancontact.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Bancontact.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Billie: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Billie.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Billie.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Bizum: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Bizum.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Bizum.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Blik: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Blik.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Blik.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Boleto.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Boleto.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Card.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Card.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct CartesBancaires: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.CartesBancaires.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.CartesBancaires.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Cashapp: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Cashapp.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Cashapp.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Crypto: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Crypto.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Crypto.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct CustomerBalance: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.CustomerBalance.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.CustomerBalance.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Eps.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Eps.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Fpx.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Fpx.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct FrMealVoucherConecs: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.FrMealVoucherConecs.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.FrMealVoucherConecs.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Giropay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Giropay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Giropay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct GooglePay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.GooglePay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.GooglePay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Grabpay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Grabpay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Grabpay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Ideal.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Ideal.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Jcb: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Jcb.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Jcb.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct KakaoPay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.KakaoPay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.KakaoPay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Klarna.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Klarna.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Konbini: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Konbini.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Konbini.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct KrCard: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.KrCard.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.KrCard.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Link: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Link.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Link.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct MbWay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.MbWay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.MbWay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Mobilepay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Mobilepay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Mobilepay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Multibanco: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Multibanco.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Multibanco.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.NaverPay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.NaverPay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct NzBankAccount: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.NzBankAccount.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.NzBankAccount.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Oxxo: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Oxxo.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Oxxo.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.P24.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.P24.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct PayByBank: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.PayByBank.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.PayByBank.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Payco: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Payco.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Payco.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Paynow: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paynow.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paynow.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Paypal: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypal.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypal.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Paypay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Paypay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Payto.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Payto.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Pix: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Pix.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Pix.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Promptpay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Promptpay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Promptpay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct RevolutPay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.RevolutPay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.RevolutPay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct SamsungPay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.SamsungPay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.SamsungPay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Satispay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Satispay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Satispay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Scalapay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Scalapay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Scalapay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.SepaDebit.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.SepaDebit.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Sequra: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sequra.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sequra.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sofort.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sofort.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Sunbit: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sunbit.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Sunbit.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Swish: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Swish.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Swish.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Twint: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Twint.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Twint.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Upi.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Upi.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.UsBankAccount.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.UsBankAccount.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct WechatPay: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.WechatPay.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.WechatPay.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Wero: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Wero.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Wero.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}

extension StripeContracts6.PaymentMethodConfigurations.Request.Update {
    @Form(keys: .snake)
    public struct Zip: Hashable, Sendable, Form.Coded {
        public var displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Zip.DisplayPreference?

        public init(displayPreference: StripeContracts6.PaymentMethodConfigurations.Request.Update.Zip.DisplayPreference? = nil) {
            self.displayPreference = displayPreference
        }
    }
}
