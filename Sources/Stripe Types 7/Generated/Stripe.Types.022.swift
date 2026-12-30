public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_4
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        public var billingDetails: Stripe.BillingDetails
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.PaymentMethod.Object
        public var type: Stripe.PaymentMethod.TypeValue
        public var acssDebit: Stripe.PaymentMethodAcssDebit?
        public var affirm: JSON?
        public var afterpayClearpay: JSON?
        public var alipay: JSON?
        public var allowRedisplay: Stripe.PaymentMethod.AllowRedisplay?
        public var alma: JSON?
        public var amazonPay: JSON?
        public var auBecsDebit: Stripe.PaymentMethodAuBecsDebit?
        public var bacsDebit: Stripe.PaymentMethodBacsDebit?
        public var bancontact: JSON?
        public var billie: JSON?
        public var bizum: Stripe.PaymentMethodBizum?
        public var blik: Stripe.PaymentMethodBlik?
        public var boleto: Stripe.PaymentMethodBoleto?
        public var card: Stripe.PaymentMethodCard?
        public var cardPresent: Stripe.PaymentMethodCardPresent?
        public var cashapp: Stripe.PaymentMethodCashapp?
        public var crypto: JSON?
        public var custom: Stripe.PaymentMethodCustom?
        public var customer: Stripe.Expandable<Stripe.Customer>?
        public var customerAccount: String?
        public var customerBalance: JSON?
        public var eps: Stripe.PaymentMethodEps?
        public var fpx: Stripe.PaymentMethodFpx?
        public var giropay: JSON?
        public var grabpay: JSON?
        public var ideal: Stripe.PaymentMethodIdeal?
        public var interacPresent: Stripe.PaymentMethodInteracPresent?
        public var kakaoPay: JSON?
        public var klarna: Stripe.PaymentMethodKlarna?
        public var konbini: JSON?
        public var krCard: Stripe.PaymentMethodKrCard?
        public var link: Stripe.PaymentMethodLink?
        public var mbWay: JSON?
        public var metadata: [String: String]?
        public var mobilepay: JSON?
        public var multibanco: JSON?
        public var naverPay: Stripe.PaymentMethodNaverPay?
        public var nzBankAccount: Stripe.PaymentMethodNzBankAccount?
        public var oxxo: JSON?
        public var p24: Stripe.PaymentMethodP24?
        public var payByBank: JSON?
        public var payco: JSON?
        public var paynow: JSON?
        public var paypal: Stripe.PaymentMethodPaypal?
        public var paypay: JSON?
        public var payto: Stripe.PaymentMethodPayto?
        public var pix: Stripe.PaymentMethodPix?
        public var promptpay: JSON?
        public var radarOptions: Stripe.RadarRadarOptions?
        public var revolutPay: JSON?
        public var samsungPay: JSON?
        public var satispay: JSON?
        public var scalapay: JSON?
        public var sepaDebit: Stripe.PaymentMethodSepaDebit?
        public var sequra: JSON?
        public var sofort: Stripe.PaymentMethodSofort?
        public var sunbit: JSON?
        public var swish: JSON?
        public var twint: JSON?
        public var upi: Stripe.PaymentMethodUpi?
        public var usBankAccount: Stripe.PaymentMethodUsBankAccount?
        public var wechatPay: JSON?
        public var wero: JSON?
        public var zip: JSON?

        @inline(never)
        public init(
            billingDetails: Stripe.BillingDetails,
            created: Int64,
            id: String,
            livemode: Bool,
            type: Stripe.PaymentMethod.TypeValue,
            acssDebit: Stripe.PaymentMethodAcssDebit? = nil,
            affirm: JSON? = nil,
            afterpayClearpay: JSON? = nil,
            alipay: JSON? = nil,
            allowRedisplay: Stripe.PaymentMethod.AllowRedisplay? = nil,
            alma: JSON? = nil,
            amazonPay: JSON? = nil,
            auBecsDebit: Stripe.PaymentMethodAuBecsDebit? = nil,
            bacsDebit: Stripe.PaymentMethodBacsDebit? = nil,
            bancontact: JSON? = nil,
            billie: JSON? = nil,
            bizum: Stripe.PaymentMethodBizum? = nil,
            blik: Stripe.PaymentMethodBlik? = nil,
            boleto: Stripe.PaymentMethodBoleto? = nil,
            card: Stripe.PaymentMethodCard? = nil,
            cardPresent: Stripe.PaymentMethodCardPresent? = nil,
            cashapp: Stripe.PaymentMethodCashapp? = nil,
            crypto: JSON? = nil,
            custom: Stripe.PaymentMethodCustom? = nil,
            customer: Stripe.Expandable<Stripe.Customer>? = nil,
            customerAccount: String? = nil,
            customerBalance: JSON? = nil,
            eps: Stripe.PaymentMethodEps? = nil,
            fpx: Stripe.PaymentMethodFpx? = nil,
            giropay: JSON? = nil,
            grabpay: JSON? = nil,
            ideal: Stripe.PaymentMethodIdeal? = nil,
            interacPresent: Stripe.PaymentMethodInteracPresent? = nil,
            kakaoPay: JSON? = nil,
            klarna: Stripe.PaymentMethodKlarna? = nil,
            konbini: JSON? = nil,
            krCard: Stripe.PaymentMethodKrCard? = nil,
            link: Stripe.PaymentMethodLink? = nil,
            mbWay: JSON? = nil,
            metadata: [String: String]? = nil,
            mobilepay: JSON? = nil,
            multibanco: JSON? = nil,
            naverPay: Stripe.PaymentMethodNaverPay? = nil,
            nzBankAccount: Stripe.PaymentMethodNzBankAccount? = nil,
            oxxo: JSON? = nil,
            p24: Stripe.PaymentMethodP24? = nil,
            payByBank: JSON? = nil,
            payco: JSON? = nil,
            paynow: JSON? = nil,
            paypal: Stripe.PaymentMethodPaypal? = nil,
            paypay: JSON? = nil,
            payto: Stripe.PaymentMethodPayto? = nil,
            pix: Stripe.PaymentMethodPix? = nil,
            promptpay: JSON? = nil,
            radarOptions: Stripe.RadarRadarOptions? = nil,
            revolutPay: JSON? = nil,
            samsungPay: JSON? = nil,
            satispay: JSON? = nil,
            scalapay: JSON? = nil,
            sepaDebit: Stripe.PaymentMethodSepaDebit? = nil,
            sequra: JSON? = nil,
            sofort: Stripe.PaymentMethodSofort? = nil,
            sunbit: JSON? = nil,
            swish: JSON? = nil,
            twint: JSON? = nil,
            upi: Stripe.PaymentMethodUpi? = nil,
            usBankAccount: Stripe.PaymentMethodUsBankAccount? = nil,
            wechatPay: JSON? = nil,
            wero: JSON? = nil,
            zip: JSON? = nil
        ) {
            self.billingDetails = billingDetails
            self.created = created
            self.id = id
            self.livemode = livemode
            self.type = type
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
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cardPresent = cardPresent
            self.cashapp = cashapp
            self.crypto = crypto
            self.custom = custom
            self.customer = customer
            self.customerAccount = customerAccount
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
            self.metadata = metadata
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
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
            self.object = .paymentMethod
        }

        private init(
            billingDetails: Stripe.BillingDetails,
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.PaymentMethod.Object,
            type: Stripe.PaymentMethod.TypeValue,
            acssDebit: Stripe.PaymentMethodAcssDebit?,
            affirm: JSON?,
            afterpayClearpay: JSON?,
            alipay: JSON?,
            allowRedisplay: Stripe.PaymentMethod.AllowRedisplay?,
            alma: JSON?,
            amazonPay: JSON?,
            auBecsDebit: Stripe.PaymentMethodAuBecsDebit?,
            bacsDebit: Stripe.PaymentMethodBacsDebit?,
            bancontact: JSON?,
            billie: JSON?,
            bizum: Stripe.PaymentMethodBizum?,
            blik: Stripe.PaymentMethodBlik?,
            boleto: Stripe.PaymentMethodBoleto?,
            card: Stripe.PaymentMethodCard?,
            cardPresent: Stripe.PaymentMethodCardPresent?,
            cashapp: Stripe.PaymentMethodCashapp?,
            crypto: JSON?,
            custom: Stripe.PaymentMethodCustom?,
            customer: Stripe.Expandable<Stripe.Customer>?,
            customerAccount: String?,
            customerBalance: JSON?,
            eps: Stripe.PaymentMethodEps?,
            fpx: Stripe.PaymentMethodFpx?,
            giropay: JSON?,
            grabpay: JSON?,
            ideal: Stripe.PaymentMethodIdeal?,
            interacPresent: Stripe.PaymentMethodInteracPresent?,
            kakaoPay: JSON?,
            klarna: Stripe.PaymentMethodKlarna?,
            konbini: JSON?,
            krCard: Stripe.PaymentMethodKrCard?,
            link: Stripe.PaymentMethodLink?,
            mbWay: JSON?,
            metadata: [String: String]?,
            mobilepay: JSON?,
            multibanco: JSON?,
            naverPay: Stripe.PaymentMethodNaverPay?,
            nzBankAccount: Stripe.PaymentMethodNzBankAccount?,
            oxxo: JSON?,
            p24: Stripe.PaymentMethodP24?,
            payByBank: JSON?,
            payco: JSON?,
            paynow: JSON?,
            paypal: Stripe.PaymentMethodPaypal?,
            paypay: JSON?,
            payto: Stripe.PaymentMethodPayto?,
            pix: Stripe.PaymentMethodPix?,
            promptpay: JSON?,
            radarOptions: Stripe.RadarRadarOptions?,
            revolutPay: JSON?,
            samsungPay: JSON?,
            satispay: JSON?,
            scalapay: JSON?,
            sepaDebit: Stripe.PaymentMethodSepaDebit?,
            sequra: JSON?,
            sofort: Stripe.PaymentMethodSofort?,
            sunbit: JSON?,
            swish: JSON?,
            twint: JSON?,
            upi: Stripe.PaymentMethodUpi?,
            usBankAccount: Stripe.PaymentMethodUsBankAccount?,
            wechatPay: JSON?,
            wero: JSON?,
            zip: JSON?
        ) {
            self.billingDetails = billingDetails
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.type = type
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
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
            self.card = card
            self.cardPresent = cardPresent
            self.cashapp = cashapp
            self.crypto = crypto
            self.custom = custom
            self.customer = customer
            self.customerAccount = customerAccount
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
            self.metadata = metadata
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
            self.upi = upi
            self.usBankAccount = usBankAccount
            self.wechatPay = wechatPay
            self.wero = wero
            self.zip = zip
        }
    }
}

extension Stripe.PaymentMethod.AllowRedisplay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "limited": .limited
            case "unspecified": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .limited: "limited"
        case .unspecified: "unspecified"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethod.Object {
    public var description: String { rawValue }
}

extension Stripe.PaymentMethod.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "acss_debit": .acssDebit
            case "affirm": .affirm
            case "afterpay_clearpay": .afterpayClearpay
            case "alipay": .alipay
            case "alma": .alma
            case "amazon_pay": .amazonPay
            case "au_becs_debit": .auBecsDebit
            case "bacs_debit": .bacsDebit
            case "bancontact": .bancontact
            case "billie": .billie
            case "bizum": .bizum
            case "blik": .blik
            case "boleto": .boleto
            case "card": .card
            case "card_present": .cardPresent
            case "cashapp": .cashapp
            case "crypto": .crypto
            case "custom": .custom
            case "customer_balance": .customerBalance
            case "eps": .eps
            case "fpx": .fpx
            case "giropay": .giropay
            case "grabpay": .grabpay
            case "ideal": .ideal
            case "interac_present": .interacPresent
            case "kakao_pay": .kakaoPay
            case "klarna": .klarna
            case "konbini": .konbini
            case "kr_card": .krCard
            case "link": .link
            case "mb_way": .mbWay
            case "mobilepay": .mobilepay
            case "multibanco": .multibanco
            case "naver_pay": .naverPay
            case "nz_bank_account": .nzBankAccount
            case "oxxo": .oxxo
            case "p24": .p24
            case "pay_by_bank": .payByBank
            case "payco": .payco
            case "paynow": .paynow
            case "paypal": .paypal
            case "paypay": .paypay
            case "payto": .payto
            case "pix": .pix
            case "promptpay": .promptpay
            case "revolut_pay": .revolutPay
            case "samsung_pay": .samsungPay
            case "satispay": .satispay
            case "scalapay": .scalapay
            case "sepa_debit": .sepaDebit
            case "sequra": .sequra
            case "sofort": .sofort
            case "sunbit": .sunbit
            case "swish": .swish
            case "twint": .twint
            case "upi": .upi
            case "us_bank_account": .usBankAccount
            case "wechat_pay": .wechatPay
            case "wero": .wero
            case "zip": .zip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acssDebit: "acss_debit"
        case .affirm: "affirm"
        case .afterpayClearpay: "afterpay_clearpay"
        case .alipay: "alipay"
        case .alma: "alma"
        case .amazonPay: "amazon_pay"
        case .auBecsDebit: "au_becs_debit"
        case .bacsDebit: "bacs_debit"
        case .bancontact: "bancontact"
        case .billie: "billie"
        case .bizum: "bizum"
        case .blik: "blik"
        case .boleto: "boleto"
        case .card: "card"
        case .cardPresent: "card_present"
        case .cashapp: "cashapp"
        case .crypto: "crypto"
        case .custom: "custom"
        case .customerBalance: "customer_balance"
        case .eps: "eps"
        case .fpx: "fpx"
        case .giropay: "giropay"
        case .grabpay: "grabpay"
        case .ideal: "ideal"
        case .interacPresent: "interac_present"
        case .kakaoPay: "kakao_pay"
        case .klarna: "klarna"
        case .konbini: "konbini"
        case .krCard: "kr_card"
        case .link: "link"
        case .mbWay: "mb_way"
        case .mobilepay: "mobilepay"
        case .multibanco: "multibanco"
        case .naverPay: "naver_pay"
        case .nzBankAccount: "nz_bank_account"
        case .oxxo: "oxxo"
        case .p24: "p24"
        case .payByBank: "pay_by_bank"
        case .payco: "payco"
        case .paynow: "paynow"
        case .paypal: "paypal"
        case .paypay: "paypay"
        case .payto: "payto"
        case .pix: "pix"
        case .promptpay: "promptpay"
        case .revolutPay: "revolut_pay"
        case .samsungPay: "samsung_pay"
        case .satispay: "satispay"
        case .scalapay: "scalapay"
        case .sepaDebit: "sepa_debit"
        case .sequra: "sequra"
        case .sofort: "sofort"
        case .sunbit: "sunbit"
        case .swish: "swish"
        case .twint: "twint"
        case .upi: "upi"
        case .usBankAccount: "us_bank_account"
        case .wechatPay: "wechat_pay"
        case .wero: "wero"
        case .zip: "zip"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethod {
    public enum AllowRedisplay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case limited
        case unspecified
        case other(String)
    }
}

extension Stripe.PaymentMethod {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentMethod = "payment_method"
    }
}

extension Stripe.PaymentMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acssDebit
        case affirm
        case afterpayClearpay
        case alipay
        case alma
        case amazonPay
        case auBecsDebit
        case bacsDebit
        case bancontact
        case billie
        case bizum
        case blik
        case boleto
        case card
        case cardPresent
        case cashapp
        case crypto
        case custom
        case customerBalance
        case eps
        case fpx
        case giropay
        case grabpay
        case ideal
        case interacPresent
        case kakaoPay
        case klarna
        case konbini
        case krCard
        case link
        case mbWay
        case mobilepay
        case multibanco
        case naverPay
        case nzBankAccount
        case oxxo
        case p24
        case payByBank
        case payco
        case paynow
        case paypal
        case paypay
        case payto
        case pix
        case promptpay
        case revolutPay
        case samsungPay
        case satispay
        case scalapay
        case sepaDebit
        case sequra
        case sofort
        case sunbit
        case swish
        case twint
        case upi
        case usBankAccount
        case wechatPay
        case wero
        case zip
        case other(String)
    }
}
