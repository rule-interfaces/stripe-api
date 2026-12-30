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
import JSON
public import Stripe_Types

extension StripeContracts9.TestHelpers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConfirmationTokens: ConfirmationTokens.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts9.TestHelpers.ConfirmationTokens.Request.CreateHeaders,
                _ request: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.ConfirmationToken
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens: HTTP.Interface {}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/confirmation_tokens"
        HTTP.Header.record(StripeContracts9.TestHelpers.ConfirmationTokens.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.self)
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens {
    public enum Request {}
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var paymentMethod: String?
        public var paymentMethodData: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData?
        public var paymentMethodOptions: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions?
        public var returnUrl: String?
        public var setupFutureUsage: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.SetupFutureUsage?
        public var shipping: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.Shipping?

        @inline(never)
        public init(
            expand: [String]? = nil,
            paymentMethod: String? = nil,
            paymentMethodData: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData? = nil,
            paymentMethodOptions: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions? = nil,
            returnUrl: String? = nil,
            setupFutureUsage: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.SetupFutureUsage? = nil,
            shipping: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.Shipping? = nil
        ) {
            self.expand = expand
            self.paymentMethod = paymentMethod
            self.paymentMethodData = paymentMethodData
            self.paymentMethodOptions = paymentMethodOptions
            self.returnUrl = returnUrl
            self.setupFutureUsage = setupFutureUsage
            self.shipping = shipping
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.AllowRedisplay {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.BillingDetails {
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Eps.Bank {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Eps {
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Fpx.Bank {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Fpx {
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Ideal.Bank {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Ideal {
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Klarna {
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.NaverPay.Funding {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.NaverPay {
    public enum Funding: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case points
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.P24.Bank {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.P24 {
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Sofort.Country {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Sofort {
    public enum Country: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case at = "AT"
        case be = "BE"
        case de = "DE"
        case es = "ES"
        case it = "IT"
        case nl = "NL"
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Upi.MandateOptions.AmountType {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Upi.MandateOptions {
    public enum AmountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixed
        case maximum
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Upi {
    @Form(keys: .snake)
    public struct MandateOptions: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var amountType: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Upi.MandateOptions.AmountType?
        public var description: String?
        public var endDate: Int64?

        public init(
            amount: Int64? = nil,
            amountType: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Upi.MandateOptions.AmountType? = nil,
            description: String? = nil,
            endDate: Int64? = nil
        ) {
            self.amount = amount
            self.amountType = amountType
            self.description = description
            self.endDate = endDate
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.UsBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.UsBankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.UsBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.UsBankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case savings
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    public enum AllowRedisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case limited
        case unspecified
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct BillingDetails: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.BillingDetails.Address>?
        public var email: Stripe.Change<String>?
        public var name: Stripe.Change<String>?
        public var phone: Stripe.Change<String>?
        public var taxId: String?

        public init(
            address: Stripe.Change<StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.BillingDetails.Address>? = nil,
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Boleto: Hashable, Sendable, Form.Coded {
        public var taxId: String

        public init(taxId: String) {
            self.taxId = taxId
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Eps: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Eps.Bank?

        public init(bank: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Eps.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Fpx: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Fpx.Bank

        public init(bank: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Fpx.Bank) {
            self.bank = bank
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Ideal: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Ideal.Bank?

        public init(bank: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Ideal.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Klarna: Hashable, Sendable, Form.Coded {
        public var dob: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Klarna.Dob?

        public init(dob: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Klarna.Dob? = nil) {
            self.dob = dob
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct NaverPay: Hashable, Sendable, Form.Coded {
        public var funding: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.NaverPay.Funding?

        public init(funding: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.NaverPay.Funding? = nil) {
            self.funding = funding
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct P24: Hashable, Sendable, Form.Coded {
        public var bank: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.P24.Bank?

        public init(bank: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.P24.Bank? = nil) {
            self.bank = bank
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct RadarOptions: Hashable, Sendable, Form.Coded {
        public var session: String?

        public init(session: String? = nil) {
            self.session = session
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct SepaDebit: Hashable, Sendable, Form.Coded {
        public var iban: String

        public init(iban: String) {
            self.iban = iban
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Sofort: Hashable, Sendable, Form.Coded {
        public var country: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Sofort.Country

        public init(country: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Sofort.Country) {
            self.country = country
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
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
        case cashapp
        case crypto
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct Upi: Hashable, Sendable, Form.Coded {
        public var mandateOptions: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Upi.MandateOptions?

        public init(mandateOptions: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Upi.MandateOptions? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public var accountHolderType: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.UsBankAccount.AccountHolderType?
        public var accountNumber: String?
        public var accountType: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.UsBankAccount.AccountType?
        public var financialConnectionsAccount: String?
        public var routingNumber: String?
        public var token: String?

        public init(
            accountHolderType: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.UsBankAccount.AccountHolderType? = nil,
            accountNumber: String? = nil,
            accountType: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.UsBankAccount.AccountType? = nil,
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions.Card.Installments.Plan.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions.Card.Installments.Plan {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bonus
        case fixedCount = "fixed_count"
        case revolving
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions.Card.Installments {
    @Form(keys: .snake)
    public struct Plan: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions.Card.Installments.Plan.TypeValue
        public var count: Int64?
        public var interval: String?

        public init(type: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions.Card.Installments.Plan.TypeValue, count: Int64? = nil, interval: String? = nil) {
            self.type = type
            self.count = count
            self.interval = interval
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions.Card {
    @Form(keys: .snake)
    public struct Installments: Hashable, Sendable, Form.Coded {
        public var plan: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions.Card.Installments.Plan

        public init(plan: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions.Card.Installments.Plan) {
            self.plan = plan
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var installments: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions.Card.Installments?

        public init(installments: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions.Card.Installments? = nil) {
            self.installments = installments
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.SetupFutureUsage {
    public var description: String { rawValue }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.Shipping {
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethodData: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.TypeValue
        public var acssDebit: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.AcssDebit?
        public var affirm: [String: String]?
        public var afterpayClearpay: [String: String]?
        public var alipay: [String: String]?
        public var allowRedisplay: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.AllowRedisplay?
        public var alma: [String: String]?
        public var amazonPay: [String: String]?
        public var auBecsDebit: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.AuBecsDebit?
        public var bacsDebit: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.BacsDebit?
        public var bancontact: [String: String]?
        public var billie: [String: String]?
        public var billingDetails: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.BillingDetails?
        public var bizum: [String: String]?
        public var blik: [String: String]?
        public var boleto: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Boleto?
        public var cashapp: [String: String]?
        public var crypto: [String: String]?
        public var customerBalance: [String: String]?
        public var eps: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Eps?
        public var fpx: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Fpx?
        public var giropay: [String: String]?
        public var grabpay: [String: String]?
        public var ideal: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Ideal?
        public var interacPresent: [String: String]?
        public var kakaoPay: [String: String]?
        public var klarna: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Klarna?
        public var konbini: [String: String]?
        public var krCard: [String: String]?
        public var link: [String: String]?
        public var mbWay: [String: String]?
        public var metadata: [String: String]?
        public var mobilepay: [String: String]?
        public var multibanco: [String: String]?
        public var naverPay: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.NaverPay?
        public var nzBankAccount: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.NzBankAccount?
        public var oxxo: [String: String]?
        public var p24: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.P24?
        public var payByBank: [String: String]?
        public var payco: [String: String]?
        public var paynow: [String: String]?
        public var paypal: [String: String]?
        public var paypay: [String: String]?
        public var payto: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Payto?
        public var pix: [String: String]?
        public var promptpay: [String: String]?
        public var radarOptions: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.RadarOptions?
        public var revolutPay: [String: String]?
        public var samsungPay: [String: String]?
        public var satispay: [String: String]?
        public var scalapay: [String: String]?
        public var sepaDebit: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.SepaDebit?
        public var sequra: [String: String]?
        public var sofort: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Sofort?
        public var sunbit: [String: String]?
        public var swish: [String: String]?
        public var twint: [String: String]?
        public var upi: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Upi?
        public var usBankAccount: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.UsBankAccount?
        public var wechatPay: [String: String]?
        public var wero: [String: String]?
        public var zip: [String: String]?

        @inline(never)
        public init(
            type: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.TypeValue,
            acssDebit: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.AcssDebit? = nil,
            affirm: [String: String]? = nil,
            afterpayClearpay: [String: String]? = nil,
            alipay: [String: String]? = nil,
            allowRedisplay: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.AllowRedisplay? = nil,
            alma: [String: String]? = nil,
            amazonPay: [String: String]? = nil,
            auBecsDebit: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.AuBecsDebit? = nil,
            bacsDebit: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.BacsDebit? = nil,
            bancontact: [String: String]? = nil,
            billie: [String: String]? = nil,
            billingDetails: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.BillingDetails? = nil,
            bizum: [String: String]? = nil,
            blik: [String: String]? = nil,
            boleto: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Boleto? = nil,
            cashapp: [String: String]? = nil,
            crypto: [String: String]? = nil,
            customerBalance: [String: String]? = nil,
            eps: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Eps? = nil,
            fpx: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Fpx? = nil,
            giropay: [String: String]? = nil,
            grabpay: [String: String]? = nil,
            ideal: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Ideal? = nil,
            interacPresent: [String: String]? = nil,
            kakaoPay: [String: String]? = nil,
            klarna: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Klarna? = nil,
            konbini: [String: String]? = nil,
            krCard: [String: String]? = nil,
            link: [String: String]? = nil,
            mbWay: [String: String]? = nil,
            metadata: [String: String]? = nil,
            mobilepay: [String: String]? = nil,
            multibanco: [String: String]? = nil,
            naverPay: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.NaverPay? = nil,
            nzBankAccount: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.NzBankAccount? = nil,
            oxxo: [String: String]? = nil,
            p24: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.P24? = nil,
            payByBank: [String: String]? = nil,
            payco: [String: String]? = nil,
            paynow: [String: String]? = nil,
            paypal: [String: String]? = nil,
            paypay: [String: String]? = nil,
            payto: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Payto? = nil,
            pix: [String: String]? = nil,
            promptpay: [String: String]? = nil,
            radarOptions: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.RadarOptions? = nil,
            revolutPay: [String: String]? = nil,
            samsungPay: [String: String]? = nil,
            satispay: [String: String]? = nil,
            scalapay: [String: String]? = nil,
            sepaDebit: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.SepaDebit? = nil,
            sequra: [String: String]? = nil,
            sofort: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Sofort? = nil,
            sunbit: [String: String]? = nil,
            swish: [String: String]? = nil,
            twint: [String: String]? = nil,
            upi: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.Upi? = nil,
            usBankAccount: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodData.UsBankAccount? = nil,
            wechatPay: [String: String]? = nil,
            wero: [String: String]? = nil,
            zip: [String: String]? = nil
        ) {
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
            self.billingDetails = billingDetails
            self.bizum = bizum
            self.blik = blik
            self.boleto = boleto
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

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var card: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions.Card?

        public init(card: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.PaymentMethodOptions.Card? = nil) {
            self.card = card
        }
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create {
    public enum SetupFutureUsage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offSession = "off_session"
        case onSession = "on_session"
    }
}

extension StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.Shipping.Address
        public var name: String
        public var phone: Stripe.Change<String>?

        public init(address: StripeContracts9.TestHelpers.ConfirmationTokens.Request.Create.Shipping.Address, name: String, phone: Stripe.Change<String>? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}
