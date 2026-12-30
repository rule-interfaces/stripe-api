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
public import Stripe_Types_7

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethods: PaymentMethods.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts6.PaymentMethods.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.PaymentMethods.Reply.List
            func create(
                _ headers: StripeContracts6.PaymentMethods.Request.CreateHeaders,
                _ request: StripeContracts6.PaymentMethods.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.PaymentMethod
            func get(paymentMethod: String, _ query: StripeContracts6.PaymentMethods.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.PaymentMethod
            func update(
                paymentMethod: String,
                _ headers: StripeContracts6.PaymentMethods.Request.UpdateHeaders,
                _ request: StripeContracts6.PaymentMethods.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.PaymentMethod
            func attach(
                paymentMethod: String,
                _ headers: StripeContracts6.PaymentMethods.Request.AttachHeaders,
                _ request: StripeContracts6.PaymentMethods.Request.Attach
            ) async throws(Stripe.Failure) -> Stripe.PaymentMethod
            func detach(
                paymentMethod: String,
                _ headers: StripeContracts6.PaymentMethods.Request.DetachHeaders,
                _ request: StripeContracts6.PaymentMethods.Request.Detach
            ) async throws(Stripe.Failure) -> Stripe.PaymentMethod
        }
    }
}

extension StripeContracts6.PaymentMethods: HTTP.Interface {}

extension StripeContracts6.PaymentMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_methods"
        HTTP.Query.form(StripeContracts6.PaymentMethods.Request.ListQuery.self)
    }
}

extension StripeContracts6.PaymentMethods.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_methods"
        HTTP.Header.record(StripeContracts6.PaymentMethods.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentMethods.Request.Create.self)
    }
}

extension StripeContracts6.PaymentMethods.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_methods"
        \.paymentMethod
        HTTP.Query.form(StripeContracts6.PaymentMethods.Request.GetQuery.self)
    }
}

extension StripeContracts6.PaymentMethods.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_methods"
        \.paymentMethod
        HTTP.Header.record(StripeContracts6.PaymentMethods.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentMethods.Request.Update.self)
    }
}

extension StripeContracts6.PaymentMethods.Attach: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_methods"
        \.paymentMethod
        "attach"
        HTTP.Header.record(StripeContracts6.PaymentMethods.Request.AttachHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentMethods.Request.Attach.self)
    }
}

extension StripeContracts6.PaymentMethods.Detach: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_methods"
        \.paymentMethod
        "detach"
        HTTP.Header.record(StripeContracts6.PaymentMethods.Request.DetachHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentMethods.Request.Detach.self)
    }
}

extension StripeContracts6.PaymentMethods {
    public enum Request {}
}

extension StripeContracts6.PaymentMethods.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var allowRedisplay: StripeContracts6.PaymentMethods.Request.ListQuery.AllowRedisplay?
        public var customer: String?
        public var customerAccount: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var type: StripeContracts6.PaymentMethods.Request.ListQuery.TypeValue?

        public init(
            allowRedisplay: StripeContracts6.PaymentMethods.Request.ListQuery.AllowRedisplay? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            type: StripeContracts6.PaymentMethods.Request.ListQuery.TypeValue? = nil
        ) {
            self.allowRedisplay = allowRedisplay
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.type = type
        }
    }
}

extension StripeContracts6.PaymentMethods.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethods.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var acssDebit: StripeContracts6.PaymentMethods.Request.Create.AcssDebit?
        public var affirm: [String: String]?
        public var afterpayClearpay: [String: String]?
        public var alipay: [String: String]?
        public var allowRedisplay: StripeContracts6.PaymentMethods.Request.Create.AllowRedisplay?
        public var alma: [String: String]?
        public var amazonPay: [String: String]?
        public var auBecsDebit: StripeContracts6.PaymentMethods.Request.Create.AuBecsDebit?
        public var bacsDebit: StripeContracts6.PaymentMethods.Request.Create.BacsDebit?
        public var bancontact: [String: String]?
        public var billie: [String: String]?
        public var billingDetails: StripeContracts6.PaymentMethods.Request.Create.BillingDetails?
        public var bizum: [String: String]?
        public var blik: [String: String]?
        public var boleto: StripeContracts6.PaymentMethods.Request.Create.Boleto?
        public var card: StripeContracts6.PaymentMethods.Request.Create.Card?
        public var cashapp: [String: String]?
        public var crypto: [String: String]?
        public var custom: StripeContracts6.PaymentMethods.Request.Create.Custom?
        public var customer: String?
        public var customerBalance: [String: String]?
        public var eps: StripeContracts6.PaymentMethods.Request.Create.Eps?
        public var expand: [String]?
        public var fpx: StripeContracts6.PaymentMethods.Request.Create.Fpx?
        public var giropay: [String: String]?
        public var grabpay: [String: String]?
        public var ideal: StripeContracts6.PaymentMethods.Request.Create.Ideal?
        public var interacPresent: [String: String]?
        public var kakaoPay: [String: String]?
        public var klarna: StripeContracts6.PaymentMethods.Request.Create.Klarna?
        public var konbini: [String: String]?
        public var krCard: [String: String]?
        public var link: [String: String]?
        public var mbWay: [String: String]?
        public var metadata: [String: String]?
        public var mobilepay: [String: String]?
        public var multibanco: [String: String]?
        public var naverPay: StripeContracts6.PaymentMethods.Request.Create.NaverPay?
        public var nzBankAccount: StripeContracts6.PaymentMethods.Request.Create.NzBankAccount?
        public var oxxo: [String: String]?
        public var p24: StripeContracts6.PaymentMethods.Request.Create.P24?
        public var payByBank: [String: String]?
        public var payco: [String: String]?
        public var paymentMethod: String?
        public var paynow: [String: String]?
        public var paypal: [String: String]?
        public var paypay: [String: String]?
        public var payto: StripeContracts6.PaymentMethods.Request.Create.Payto?
        public var pix: [String: String]?
        public var promptpay: [String: String]?
        public var radarOptions: StripeContracts6.PaymentMethods.Request.Create.RadarOptions?
        public var revolutPay: [String: String]?
        public var samsungPay: [String: String]?
        public var satispay: [String: String]?
        public var scalapay: [String: String]?
        public var sepaDebit: StripeContracts6.PaymentMethods.Request.Create.SepaDebit?
        public var sequra: [String: String]?
        public var sofort: StripeContracts6.PaymentMethods.Request.Create.Sofort?
        public var sunbit: [String: String]?
        public var swish: [String: String]?
        public var twint: [String: String]?
        public var type: StripeContracts6.PaymentMethods.Request.Create.TypeValue?
        public var upi: StripeContracts6.PaymentMethods.Request.Create.Upi?
        public var usBankAccount: StripeContracts6.PaymentMethods.Request.Create.UsBankAccount?
        public var wechatPay: [String: String]?
        public var wero: [String: String]?
        public var zip: [String: String]?

        @inline(never)
        public init(
            acssDebit: StripeContracts6.PaymentMethods.Request.Create.AcssDebit? = nil,
            affirm: [String: String]? = nil,
            afterpayClearpay: [String: String]? = nil,
            alipay: [String: String]? = nil,
            allowRedisplay: StripeContracts6.PaymentMethods.Request.Create.AllowRedisplay? = nil,
            alma: [String: String]? = nil,
            amazonPay: [String: String]? = nil,
            auBecsDebit: StripeContracts6.PaymentMethods.Request.Create.AuBecsDebit? = nil,
            bacsDebit: StripeContracts6.PaymentMethods.Request.Create.BacsDebit? = nil,
            bancontact: [String: String]? = nil,
            billie: [String: String]? = nil,
            billingDetails: StripeContracts6.PaymentMethods.Request.Create.BillingDetails? = nil,
            bizum: [String: String]? = nil,
            blik: [String: String]? = nil,
            boleto: StripeContracts6.PaymentMethods.Request.Create.Boleto? = nil,
            card: StripeContracts6.PaymentMethods.Request.Create.Card? = nil,
            cashapp: [String: String]? = nil,
            crypto: [String: String]? = nil,
            custom: StripeContracts6.PaymentMethods.Request.Create.Custom? = nil,
            customer: String? = nil,
            customerBalance: [String: String]? = nil,
            eps: StripeContracts6.PaymentMethods.Request.Create.Eps? = nil,
            expand: [String]? = nil,
            fpx: StripeContracts6.PaymentMethods.Request.Create.Fpx? = nil,
            giropay: [String: String]? = nil,
            grabpay: [String: String]? = nil,
            ideal: StripeContracts6.PaymentMethods.Request.Create.Ideal? = nil,
            interacPresent: [String: String]? = nil,
            kakaoPay: [String: String]? = nil,
            klarna: StripeContracts6.PaymentMethods.Request.Create.Klarna? = nil,
            konbini: [String: String]? = nil,
            krCard: [String: String]? = nil,
            link: [String: String]? = nil,
            mbWay: [String: String]? = nil,
            metadata: [String: String]? = nil,
            mobilepay: [String: String]? = nil,
            multibanco: [String: String]? = nil,
            naverPay: StripeContracts6.PaymentMethods.Request.Create.NaverPay? = nil,
            nzBankAccount: StripeContracts6.PaymentMethods.Request.Create.NzBankAccount? = nil,
            oxxo: [String: String]? = nil,
            p24: StripeContracts6.PaymentMethods.Request.Create.P24? = nil,
            payByBank: [String: String]? = nil,
            payco: [String: String]? = nil,
            paymentMethod: String? = nil,
            paynow: [String: String]? = nil,
            paypal: [String: String]? = nil,
            paypay: [String: String]? = nil,
            payto: StripeContracts6.PaymentMethods.Request.Create.Payto? = nil,
            pix: [String: String]? = nil,
            promptpay: [String: String]? = nil,
            radarOptions: StripeContracts6.PaymentMethods.Request.Create.RadarOptions? = nil,
            revolutPay: [String: String]? = nil,
            samsungPay: [String: String]? = nil,
            satispay: [String: String]? = nil,
            scalapay: [String: String]? = nil,
            sepaDebit: StripeContracts6.PaymentMethods.Request.Create.SepaDebit? = nil,
            sequra: [String: String]? = nil,
            sofort: StripeContracts6.PaymentMethods.Request.Create.Sofort? = nil,
            sunbit: [String: String]? = nil,
            swish: [String: String]? = nil,
            twint: [String: String]? = nil,
            type: StripeContracts6.PaymentMethods.Request.Create.TypeValue? = nil,
            upi: StripeContracts6.PaymentMethods.Request.Create.Upi? = nil,
            usBankAccount: StripeContracts6.PaymentMethods.Request.Create.UsBankAccount? = nil,
            wechatPay: [String: String]? = nil,
            wero: [String: String]? = nil,
            zip: [String: String]? = nil
        ) {
            self.acssDebit = acssDebit
            self.affirm = affirm
            self.afterpayClearpay = afterpayClearpay
            self.alipay = alipay
            self.allowRedisplay = allowRedisplay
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
            self.cashapp = cashapp
            self.crypto = crypto
            self.custom = custom
            self.customer = customer
            self.customerBalance = customerBalance
            self.eps = eps
            self.expand = expand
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
            self.metadata = metadata
            self.mobilepay = mobilepay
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
            self.radarOptions = radarOptions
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
            self.type = type
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
        }
    }
}

extension StripeContracts6.PaymentMethods.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.PaymentMethods.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethods.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var allowRedisplay: StripeContracts6.PaymentMethods.Request.Update.AllowRedisplay?
        public var billingDetails: StripeContracts6.PaymentMethods.Request.Update.BillingDetails?
        public var card: StripeContracts6.PaymentMethods.Request.Update.Card?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var usBankAccount: StripeContracts6.PaymentMethods.Request.Update.UsBankAccount?

        public init(
            allowRedisplay: StripeContracts6.PaymentMethods.Request.Update.AllowRedisplay? = nil,
            billingDetails: StripeContracts6.PaymentMethods.Request.Update.BillingDetails? = nil,
            card: StripeContracts6.PaymentMethods.Request.Update.Card? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            usBankAccount: StripeContracts6.PaymentMethods.Request.Update.UsBankAccount? = nil
        ) {
            self.allowRedisplay = allowRedisplay
            self.billingDetails = billingDetails
            self.card = card
            self.expand = expand
            self.metadata = metadata
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts6.PaymentMethods.Request {
    public struct AttachHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethods.Request {
    @Form(keys: .snake)
    public struct Attach: Hashable, Sendable, Form.Coded {
        public var customer: String?
        public var customerAccount: String?
        public var expand: [String]?

        public init(customer: String? = nil, customerAccount: String? = nil, expand: [String]? = nil) {
            self.customer = customer
            self.customerAccount = customerAccount
            self.expand = expand
        }
    }
}

extension StripeContracts6.PaymentMethods.Request {
    public struct DetachHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethods.Request {
    @Form(keys: .snake)
    public struct Detach: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.PaymentMethods {
    public enum Reply {}
}

extension StripeContracts6.PaymentMethods.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PaymentMethod]
        public var hasMore: Bool
        public let object: StripeContracts6.PaymentMethods.Reply.List.Object
        public var url: String

        public init(data: [Stripe.PaymentMethod], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.PaymentMethod], hasMore: Bool, object: StripeContracts6.PaymentMethods.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.ListQuery.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.ListQuery {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts6.PaymentMethods.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case custom
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case link
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts6.PaymentMethods.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.PaymentMethods.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentMethods.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Create.BillingDetails {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.Card.CardDetailsParams.Networks.Preferred {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Create.Card.CardDetailsParams.Networks {
    public enum Preferred: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cartesBancaires = "cartes_bancaires"
        case mastercard
        case visa
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.Card.CardDetailsParams {
    @Form(keys: .snake)
    public struct Networks: Hashable, Sendable, Form.Coded {
        public var preferred: StripeContracts6.PaymentMethods.Request.Create.Card.CardDetailsParams.Networks.Preferred?

        public init(preferred: StripeContracts6.PaymentMethods.Request.Create.Card.CardDetailsParams.Networks.Preferred? = nil) {
            self.preferred = preferred
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.Card {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts6.PaymentMethods.Request.Create.Card.CardDetailsParams.fields, node) { return .cardDetailsParams(value) }
                if let value = Stripe.read(StripeContracts6.PaymentMethods.Request.Create.Card.TokenParams.fields, node) { return .tokenParams(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .cardDetailsParams(let value): try StripeContracts6.PaymentMethods.Request.Create.Card.CardDetailsParams.fields.serialize(value, into: &node)
                case .tokenParams(let value): try StripeContracts6.PaymentMethods.Request.Create.Card.TokenParams.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.Card {
    @Form(keys: .snake)
    public struct CardDetailsParams: Hashable, Sendable, Form.Coded {
        public var expMonth: Int64
        public var expYear: Int64
        public var number: String
        public var cvc: String?
        public var networks: StripeContracts6.PaymentMethods.Request.Create.Card.CardDetailsParams.Networks?

        public init(expMonth: Int64, expYear: Int64, number: String, cvc: String? = nil, networks: StripeContracts6.PaymentMethods.Request.Create.Card.CardDetailsParams.Networks? = nil) {
            self.expMonth = expMonth
            self.expYear = expYear
            self.number = number
            self.cvc = cvc
            self.networks = networks
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.Card {
    @Form(keys: .snake)
    public struct TokenParams: Hashable, Sendable, Form.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.Eps.Bank {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Create.Eps {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case arzteUndApothekerBank = "arzte_und_apotheker_bank"
        case austrianAnadiBankAg = "austrian_anadi_bank_ag"
        case bankAustria = "bank_austria"
        case bankhausCarlSpangler = "bankhaus_carl_spangler"
        case bankhausSchelhammerUndSchatteraAg = "bankhaus_schelhammer_und_schattera_ag"
        case bawagPskAg = "bawag_psk_ag"
        case bksBankAg = "bks_bank_ag"
        case brullKallmusBankAg = "brull_kallmus_bank_ag"
        case btvVierLanderBank = "btv_vier_lander_bank"
        case capitalBankGraweGruppeAg = "capital_bank_grawe_gruppe_ag"
        case deutscheBankAg = "deutsche_bank_ag"
        case dolomitenbank
        case easybankAg = "easybank_ag"
        case ersteBankUndSparkassen = "erste_bank_und_sparkassen"
        case hypoAlpeadriabankInternationalAg = "hypo_alpeadriabank_international_ag"
        case hypoBankBurgenlandAktiengesellschaft = "hypo_bank_burgenland_aktiengesellschaft"
        case hypoNoeLbFurNiederosterreichUWien = "hypo_noe_lb_fur_niederosterreich_u_wien"
        case hypoOberosterreichSalzburgSteiermark = "hypo_oberosterreich_salzburg_steiermark"
        case hypoTirolBankAg = "hypo_tirol_bank_ag"
        case hypoVorarlbergBankAg = "hypo_vorarlberg_bank_ag"
        case marchfelderBank = "marchfelder_bank"
        case oberbankAg = "oberbank_ag"
        case raiffeisenBankengruppeOsterreich = "raiffeisen_bankengruppe_osterreich"
        case schoellerbankAg = "schoellerbank_ag"
        case spardaBankWien = "sparda_bank_wien"
        case volksbankGruppe = "volksbank_gruppe"
        case volkskreditbankAg = "volkskreditbank_ag"
        case vrBankBraunau = "vr_bank_braunau"
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.Fpx.Bank {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Create.Fpx {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case affinBank = "affin_bank"
        case agrobank
        case allianceBank = "alliance_bank"
        case ambank
        case bankIslam = "bank_islam"
        case bankMuamalat = "bank_muamalat"
        case bankOfChina = "bank_of_china"
        case bankRakyat = "bank_rakyat"
        case bnpParibas = "bnp_paribas"
        case bsn
        case cimb
        case citibank
        case deutscheBank = "deutsche_bank"
        case hongLeongBank = "hong_leong_bank"
        case hsbc
        case kfh
        case maybank2e
        case maybank2u
        case mbsbBank = "mbsb_bank"
        case ocbc
        case pbEnterprise = "pb_enterprise"
        case publicBank = "public_bank"
        case rhb
        case standardChartered = "standard_chartered"
        case uob
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.Ideal.Bank {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Create.Ideal {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abnAmro = "abn_amro"
        case adyen
        case asnBank = "asn_bank"
        case bunq
        case buut
        case finom
        case handelsbanken
        case ing
        case knab
        case mollie
        case moneyou
        case n26
        case nn
        case rabobank
        case regiobank
        case revolut
        case snsBank = "sns_bank"
        case triodosBank = "triodos_bank"
        case vanLanschot = "van_lanschot"
        case yoursafe
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.Klarna {
    @Form(keys: .snake)
    public struct Dob: Hashable, Sendable, Form.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.NaverPay.Funding {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Create.NaverPay {
    public enum Funding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case points
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.P24.Bank {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Create.P24 {
    public enum Bank: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aliorBank = "alior_bank"
        case bankMillennium = "bank_millennium"
        case bankNowyBfgSa = "bank_nowy_bfg_sa"
        case bankPekaoSa = "bank_pekao_sa"
        case bankiSpbdzielcze = "banki_spbdzielcze"
        case blik
        case bnpParibas = "bnp_paribas"
        case boz
        case citiHandlowy = "citi_handlowy"
        case creditAgricole = "credit_agricole"
        case envelobank
        case etransferPocztowy24 = "etransfer_pocztowy24"
        case getinBank = "getin_bank"
        case ideabank
        case ing
        case inteligo
        case mbankMtransfer = "mbank_mtransfer"
        case nestPrzelew = "nest_przelew"
        case noblePay = "noble_pay"
        case pbacZIpko = "pbac_z_ipko"
        case plusBank = "plus_bank"
        case santanderPrzelew24 = "santander_przelew24"
        case tmobileUsbugiBankowe = "tmobile_usbugi_bankowe"
        case toyotaBank = "toyota_bank"
        case velobank
        case volkswagenBank = "volkswagen_bank"
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.Sofort.Country {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Create.Sofort {
    public enum Country: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case at = "AT"
        case be = "BE"
        case de = "DE"
        case es = "ES"
        case it = "IT"
        case nl = "NL"
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Create.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Create.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts6.PaymentMethods.Request.Create.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(amount: Int64? = nil, amountType: StripeContracts6.PaymentMethods.Request.Create.Upi.MandateOptions.AmountType? = nil, description: String? = nil, endDate: Int64? = nil) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.UsBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Create.UsBankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Create.UsBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts6.PaymentMethods.Request.Create.UsBankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct AcssDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var institutionNumber: String
        public var transitNumber: String

        public init(accountNumber: String, institutionNumber: String, transitNumber: String) {
            self.accountNumber = accountNumber
            self.institutionNumber = institutionNumber
            self.transitNumber = transitNumber
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct AuBecsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bsbNumber: String

        public init(accountNumber: String, bsbNumber: String) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct BacsDebit: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var sortCode: String?

        public init(accountNumber: String? = nil, sortCode: String? = nil) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts6.PaymentMethods.Request.Create.BillingDetails.Address>?
        public var email: Stripe.Change<String>?
        public var name: Stripe.Change<String>?
        public var phone: Stripe.Change<String>?
        public var taxId: String?

        public init(
            address: Stripe.Change<StripeContracts6.PaymentMethods.Request.Create.BillingDetails.Address>? = nil,
            email: Stripe.Change<String>? = nil,
            name: Stripe.Change<String>? = nil,
            phone: Stripe.Change<String>? = nil,
            taxId: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
            self.taxId = taxId
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var taxId: String

        public init(taxId: String) {
            self.taxId = taxId
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    public indirect enum Card: Hashable, Sendable, Form.Coded {
        case cardDetailsParams(StripeContracts6.PaymentMethods.Request.Create.Card.CardDetailsParams)
        case tokenParams(StripeContracts6.PaymentMethods.Request.Create.Card.TokenParams)
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct Custom: Hashable, Sendable, Form.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts6.PaymentMethods.Request.Create.Eps.Bank?

        public init(bank: StripeContracts6.PaymentMethods.Request.Create.Eps.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts6.PaymentMethods.Request.Create.Fpx.Bank

        public init(bank: StripeContracts6.PaymentMethods.Request.Create.Fpx.Bank) {
            self.bank = bank
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts6.PaymentMethods.Request.Create.Ideal.Bank?

        public init(bank: StripeContracts6.PaymentMethods.Request.Create.Ideal.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var dob: StripeContracts6.PaymentMethods.Request.Create.Klarna.Dob?

        public init(dob: StripeContracts6.PaymentMethods.Request.Create.Klarna.Dob? = nil) {
            self.dob = dob
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var funding: StripeContracts6.PaymentMethods.Request.Create.NaverPay.Funding?

        public init(funding: StripeContracts6.PaymentMethods.Request.Create.NaverPay.Funding? = nil) {
            self.funding = funding
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct NzBankAccount: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var bankCode: String
        public var branchCode: String
        public var suffix: String
        public var accountHolderName: String?
        public var reference: String?

        public init(accountNumber: String, bankCode: String, branchCode: String, suffix: String, accountHolderName: String? = nil, reference: String? = nil) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.branchCode = branchCode
            self.suffix = suffix
            self.accountHolderName = accountHolderName
            self.reference = reference
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts6.PaymentMethods.Request.Create.P24.Bank?

        public init(bank: StripeContracts6.PaymentMethods.Request.Create.P24.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct Payto: Hashable, Sendable, Form.Coded {
        public var accountNumber: String?
        public var bsbNumber: String?
        public var payId: String?

        public init(accountNumber: String? = nil, bsbNumber: String? = nil, payId: String? = nil) {
            self.accountNumber = accountNumber
            self.bsbNumber = bsbNumber
            self.payId = payId
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var session: String?

        public init(session: String? = nil) {
            self.session = session
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var iban: String

        public init(iban: String) {
            self.iban = iban
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var country: StripeContracts6.PaymentMethods.Request.Create.Sofort.Country

        public init(country: StripeContracts6.PaymentMethods.Request.Create.Sofort.Country) {
            self.country = country
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case acssDebit = "acss_debit"
        case affirm
        case afterpayClearpay = "afterpay_clearpay"
        case alipay
        case alma
        case amazonPay = "amazon_pay"
        case auBecsDebit = "au_becs_debit"
        case bacsDebit = "bacs_debit"
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cashapp
        case crypto
        case custom
        case customerBalance = "customer_balance"
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case kakaoPay = "kakao_pay"
        case klarna
        case konbini
        case krCard = "kr_card"
        case link
        case mbWay = "mb_way"
        case mobilepay
        case multibanco
        case naverPay = "naver_pay"
        case nzBankAccount = "nz_bank_account"
        case oxxo
        case p24
        case payByBank = "pay_by_bank"
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay = "revolut_pay"
        case samsungPay = "samsung_pay"
        case satispay
        case scalapay
        case sepaDebit = "sepa_debit"
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount = "us_bank_account"
        case wechatPay = "wechat_pay"
        case wero
        case zip
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts6.PaymentMethods.Request.Create.Upi.MandateOptions?

        public init(mandateOptions: StripeContracts6.PaymentMethods.Request.Create.Upi.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Create {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var accountHolderType: StripeContracts6.PaymentMethods.Request.Create.UsBankAccount.AccountHolderType?
        public var accountNumber: String?
        public var accountType: StripeContracts6.PaymentMethods.Request.Create.UsBankAccount.AccountType?
        public var financialConnectionsAccount: String?
        public var routingNumber: String?
        public var token: String?

        public init(
            accountHolderType: StripeContracts6.PaymentMethods.Request.Create.UsBankAccount.AccountHolderType? = nil,
            accountNumber: String? = nil,
            accountType: StripeContracts6.PaymentMethods.Request.Create.UsBankAccount.AccountType? = nil,
            financialConnectionsAccount: String? = nil,
            routingNumber: String? = nil,
            token: String? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.financialConnectionsAccount = financialConnectionsAccount
            self.routingNumber = routingNumber
            self.token = token
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentMethods.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Update.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Update.BillingDetails {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Update.Card.Networks.Preferred {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Update.Card.Networks {
    public enum Preferred: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cartesBancaires = "cartes_bancaires"
        case mastercard
        case visa
    }
}

extension StripeContracts6.PaymentMethods.Request.Update.Card {
    @Form(keys: .snake)
    public struct Networks: Hashable, Sendable, Form.Coded {
        public var preferred: Stripe.Change<StripeContracts6.PaymentMethods.Request.Update.Card.Networks.Preferred>?

        public init(preferred: Stripe.Change<StripeContracts6.PaymentMethods.Request.Update.Card.Networks.Preferred>? = nil) {
            self.preferred = preferred
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Update.UsBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Update.UsBankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethods.Request.Update.UsBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts6.PaymentMethods.Request.Update.UsBankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts6.PaymentMethods.Request.Update {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts6.PaymentMethods.Request.Update {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts6.PaymentMethods.Request.Update.BillingDetails.Address>?
        public var email: Stripe.Change<String>?
        public var name: Stripe.Change<String>?
        public var phone: Stripe.Change<String>?
        public var taxId: String?

        public init(
            address: Stripe.Change<StripeContracts6.PaymentMethods.Request.Update.BillingDetails.Address>? = nil,
            email: Stripe.Change<String>? = nil,
            name: Stripe.Change<String>? = nil,
            phone: Stripe.Change<String>? = nil,
            taxId: String? = nil
        ) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
            self.taxId = taxId
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Update {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var expMonth: Int64?
        public var expYear: Int64?
        public var networks: StripeContracts6.PaymentMethods.Request.Update.Card.Networks?

        public init(expMonth: Int64? = nil, expYear: Int64? = nil, networks: StripeContracts6.PaymentMethods.Request.Update.Card.Networks? = nil) {
            self.expMonth = expMonth
            self.expYear = expYear
            self.networks = networks
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.Update {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var accountHolderType: StripeContracts6.PaymentMethods.Request.Update.UsBankAccount.AccountHolderType?
        public var accountType: StripeContracts6.PaymentMethods.Request.Update.UsBankAccount.AccountType?

        public init(
            accountHolderType: StripeContracts6.PaymentMethods.Request.Update.UsBankAccount.AccountHolderType? = nil,
            accountType: StripeContracts6.PaymentMethods.Request.Update.UsBankAccount.AccountType? = nil
        ) {
            self.accountHolderType = accountHolderType
            self.accountType = accountType
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.AttachHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentMethods.Request.AttachHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethods.Request.DetachHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentMethods.Request.DetachHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
