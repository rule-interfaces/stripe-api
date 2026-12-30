public import Coder
import Coder_Macros
public import Form
import Form_ISO_4217
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import ISO_4217
public import Interface
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_6
public import Stripe_Types_7

extension StripeContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customers: Customers.Interface, Sendable {
        public protocol Interface {
            var search: StripeContracts3.Customers.Search { get }
            var balanceTransactions: StripeContracts3.Customers.BalanceTransactions { get }
            var bankAccounts: StripeContracts3.Customers.BankAccounts { get }
            var cards: StripeContracts3.Customers.Cards { get }
            var cashBalance: StripeContracts3.Customers.CashBalance { get }
            var cashBalanceTransactions: StripeContracts3.Customers.CashBalanceTransactions { get }
            var discount: StripeContracts3.Customers.Discount { get }
            var paymentMethods: StripeContracts3.Customers.PaymentMethods { get }
            var sources: StripeContracts3.Customers.Sources { get }
            var subscriptions: StripeContracts3.Customers.Subscriptions { get }
            var taxIds: StripeContracts3.Customers.TaxIds { get }
            func list(_ query: StripeContracts3.Customers.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.Customers.Reply.List
            func create(_ headers: StripeContracts3.Customers.Request.CreateHeaders, _ request: StripeContracts3.Customers.Request.Create) async throws(Stripe.Failure) -> Stripe.Customer
            func get(customer: String, _ query: StripeContracts3.Customers.Request.GetQuery) async throws(Stripe.Failure) -> StripeContracts3.Customers.Reply.Get
            func update(
                customer: String,
                _ headers: StripeContracts3.Customers.Request.UpdateHeaders,
                _ request: StripeContracts3.Customers.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.Customer
            func delete(customer: String) async throws(Stripe.Failure) -> Stripe.DeletedCustomer
            func fundingInstructions(
                customer: String,
                _ headers: StripeContracts3.Customers.Request.FundingInstructionsHeaders,
                _ request: StripeContracts3.Customers.Request.FundingInstructions
            ) async throws(Stripe.Failure) -> Stripe.FundingInstructions
        }
    }
}

extension StripeContracts3.Customers: HTTP.Interface {}

extension StripeContracts3.Customers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        HTTP.Query.form(StripeContracts3.Customers.Request.ListQuery.self)
    }
}

extension StripeContracts3.Customers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        HTTP.Header.record(StripeContracts3.Customers.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.Customers.Request.Create.self)
    }
}

extension StripeContracts3.Customers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/customers/search")
        "v1/customers"
        \.customer
        HTTP.Query.form(StripeContracts3.Customers.Request.GetQuery.self)
    }
}

extension StripeContracts3.Customers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        \.customer
        HTTP.Header.record(StripeContracts3.Customers.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts3.Customers.Request.Update.self)
    }
}

extension StripeContracts3.Customers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/customers"
        \.customer
    }
}

extension StripeContracts3.Customers.FundingInstructions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        \.customer
        "funding_instructions"
        HTTP.Header.record(StripeContracts3.Customers.Request.FundingInstructionsHeaders.self)
        HTTP.Body.form(StripeContracts3.Customers.Request.FundingInstructions.self)
    }
}

extension StripeContracts3.Customers {
    public enum Request {}
}

extension StripeContracts3.Customers.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts3.Customers.Request.ListQuery.Created?
        public var email: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var testClock: String?

        public init(
            created: StripeContracts3.Customers.Request.ListQuery.Created? = nil,
            email: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            testClock: String? = nil
        ) {
            self.created = created
            self.email = email
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.testClock = testClock
        }
    }
}

extension StripeContracts3.Customers.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts3.Customers.Request.Create.Address>?
        public var balance: Int64?
        public var businessName: Stripe.Change<String>?
        public var cashBalance: StripeContracts3.Customers.Request.Create.CashBalance?
        public var description: String?
        public var email: String?
        public var expand: [String]?
        public var individualName: Stripe.Change<String>?
        public var invoicePrefix: String?
        public var invoiceSettings: StripeContracts3.Customers.Request.Create.InvoiceSettings?
        public var metadata: Stripe.Change<[String: String]>?
        public var name: String?
        public var nextInvoiceSequence: Int64?
        public var paymentMethod: String?
        public var phone: String?
        public var preferredLocales: [String]?
        public var shipping: Stripe.Change<StripeContracts3.Customers.Request.Create.Shipping>?
        public var source: String?
        public var tax: StripeContracts3.Customers.Request.Create.Tax?
        public var taxExempt: Stripe.Change<StripeContracts3.Customers.Request.Create.TaxExempt>?
        public var taxIdData: [StripeContracts3.Customers.Request.Create.TaxIdData]?
        public var testClock: String?

        @inline(never)
        public init(
            address: Stripe.Change<StripeContracts3.Customers.Request.Create.Address>? = nil,
            balance: Int64? = nil,
            businessName: Stripe.Change<String>? = nil,
            cashBalance: StripeContracts3.Customers.Request.Create.CashBalance? = nil,
            description: String? = nil,
            email: String? = nil,
            expand: [String]? = nil,
            individualName: Stripe.Change<String>? = nil,
            invoicePrefix: String? = nil,
            invoiceSettings: StripeContracts3.Customers.Request.Create.InvoiceSettings? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            name: String? = nil,
            nextInvoiceSequence: Int64? = nil,
            paymentMethod: String? = nil,
            phone: String? = nil,
            preferredLocales: [String]? = nil,
            shipping: Stripe.Change<StripeContracts3.Customers.Request.Create.Shipping>? = nil,
            source: String? = nil,
            tax: StripeContracts3.Customers.Request.Create.Tax? = nil,
            taxExempt: Stripe.Change<StripeContracts3.Customers.Request.Create.TaxExempt>? = nil,
            taxIdData: [StripeContracts3.Customers.Request.Create.TaxIdData]? = nil,
            testClock: String? = nil
        ) {
            self.address = address
            self.balance = balance
            self.businessName = businessName
            self.cashBalance = cashBalance
            self.description = description
            self.email = email
            self.expand = expand
            self.individualName = individualName
            self.invoicePrefix = invoicePrefix
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.name = name
            self.nextInvoiceSequence = nextInvoiceSequence
            self.paymentMethod = paymentMethod
            self.phone = phone
            self.preferredLocales = preferredLocales
            self.shipping = shipping
            self.source = source
            self.tax = tax
            self.taxExempt = taxExempt
            self.taxIdData = taxIdData
            self.testClock = testClock
        }
    }
}

extension StripeContracts3.Customers.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Customers.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts3.Customers.Request.Update.Address>?
        public var balance: Int64?
        public var bankAccount: StripeContracts3.Customers.Request.Update.BankAccount?
        public var businessName: Stripe.Change<String>?
        public var card: StripeContracts3.Customers.Request.Update.Card?
        public var cashBalance: StripeContracts3.Customers.Request.Update.CashBalance?
        public var defaultAlipayAccount: String?
        public var defaultBankAccount: String?
        public var defaultCard: String?
        public var defaultSource: String?
        public var description: String?
        public var email: String?
        public var expand: [String]?
        public var individualName: Stripe.Change<String>?
        public var invoicePrefix: String?
        public var invoiceSettings: StripeContracts3.Customers.Request.Update.InvoiceSettings?
        public var metadata: Stripe.Change<[String: String]>?
        public var name: String?
        public var nextInvoiceSequence: Int64?
        public var phone: String?
        public var preferredLocales: [String]?
        public var shipping: Stripe.Change<StripeContracts3.Customers.Request.Update.Shipping>?
        public var source: String?
        public var tax: StripeContracts3.Customers.Request.Update.Tax?
        public var taxExempt: Stripe.Change<StripeContracts3.Customers.Request.Update.TaxExempt>?

        @inline(never)
        public init(
            address: Stripe.Change<StripeContracts3.Customers.Request.Update.Address>? = nil,
            balance: Int64? = nil,
            bankAccount: StripeContracts3.Customers.Request.Update.BankAccount? = nil,
            businessName: Stripe.Change<String>? = nil,
            card: StripeContracts3.Customers.Request.Update.Card? = nil,
            cashBalance: StripeContracts3.Customers.Request.Update.CashBalance? = nil,
            defaultAlipayAccount: String? = nil,
            defaultBankAccount: String? = nil,
            defaultCard: String? = nil,
            defaultSource: String? = nil,
            description: String? = nil,
            email: String? = nil,
            expand: [String]? = nil,
            individualName: Stripe.Change<String>? = nil,
            invoicePrefix: String? = nil,
            invoiceSettings: StripeContracts3.Customers.Request.Update.InvoiceSettings? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            name: String? = nil,
            nextInvoiceSequence: Int64? = nil,
            phone: String? = nil,
            preferredLocales: [String]? = nil,
            shipping: Stripe.Change<StripeContracts3.Customers.Request.Update.Shipping>? = nil,
            source: String? = nil,
            tax: StripeContracts3.Customers.Request.Update.Tax? = nil,
            taxExempt: Stripe.Change<StripeContracts3.Customers.Request.Update.TaxExempt>? = nil
        ) {
            self.address = address
            self.balance = balance
            self.bankAccount = bankAccount
            self.businessName = businessName
            self.card = card
            self.cashBalance = cashBalance
            self.defaultAlipayAccount = defaultAlipayAccount
            self.defaultBankAccount = defaultBankAccount
            self.defaultCard = defaultCard
            self.defaultSource = defaultSource
            self.description = description
            self.email = email
            self.expand = expand
            self.individualName = individualName
            self.invoicePrefix = invoicePrefix
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.name = name
            self.nextInvoiceSequence = nextInvoiceSequence
            self.phone = phone
            self.preferredLocales = preferredLocales
            self.shipping = shipping
            self.source = source
            self.tax = tax
            self.taxExempt = taxExempt
        }
    }
}

extension StripeContracts3.Customers.Request {
    public struct FundingInstructionsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.Request {
    @Form(keys: .snake)
    public struct FundingInstructions: Hashable, Sendable, Form.Coded {
        public var bankTransfer: StripeContracts3.Customers.Request.FundingInstructions.BankTransfer
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public let fundingType: StripeContracts3.Customers.Request.FundingInstructions.FundingType
        public var expand: [String]?

        public init(bankTransfer: StripeContracts3.Customers.Request.FundingInstructions.BankTransfer, currency: Coder::Coder.Text<ISO.`4217`.Code>, expand: [String]? = nil) {
            self.bankTransfer = bankTransfer
            self.currency = currency
            self.expand = expand
            self.fundingType = .bankTransfer
        }

        private init(
            bankTransfer: StripeContracts3.Customers.Request.FundingInstructions.BankTransfer,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            fundingType: StripeContracts3.Customers.Request.FundingInstructions.FundingType,
            expand: [String]?
        ) {
            self.bankTransfer = bankTransfer
            self.currency = currency
            self.fundingType = fundingType
            self.expand = expand
        }
    }
}

extension StripeContracts3.Customers {
    public enum Reply {}
}

extension StripeContracts3.Customers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Customer]
        public var hasMore: Bool
        public let object: StripeContracts3.Customers.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Customer], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Customer], hasMore: Bool, object: StripeContracts3.Customers.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.Customers.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension StripeContracts3.Customers.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts3.Customers.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts3.Customers.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts3.Customers.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts3.Customers.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts3.Customers.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts3.Customers.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts3.Customers.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Customers.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.Request.Create.CashBalance.Settings.ReconciliationMode {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.Create.CashBalance.Settings {
    public enum ReconciliationMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case manual
        case merchantDefault = "merchant_default"
    }
}

extension StripeContracts3.Customers.Request.Create.CashBalance {
    @Form(keys: .snake)
    public struct Settings: Hashable, Sendable, Form.Coded {
        public var reconciliationMode: StripeContracts3.Customers.Request.Create.CashBalance.Settings.ReconciliationMode?

        public init(reconciliationMode: StripeContracts3.Customers.Request.Create.CashBalance.Settings.ReconciliationMode? = nil) {
            self.reconciliationMode = reconciliationMode
        }
    }
}

extension StripeContracts3.Customers.Request.Create.InvoiceSettings.RenderingOptions.AmountTaxDisplay {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.Create.InvoiceSettings.RenderingOptions {
    public enum AmountTaxDisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case excludeTax = "exclude_tax"
        case includeInclusiveTax = "include_inclusive_tax"
    }
}

extension StripeContracts3.Customers.Request.Create.InvoiceSettings {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts3.Customers.Request.Create.InvoiceSettings {
    @Form(keys: .snake)
    public struct RenderingOptions: Hashable, Sendable, Form.Coded {
        public var amountTaxDisplay: Stripe.Change<StripeContracts3.Customers.Request.Create.InvoiceSettings.RenderingOptions.AmountTaxDisplay>?
        public var template: String?

        public init(amountTaxDisplay: Stripe.Change<StripeContracts3.Customers.Request.Create.InvoiceSettings.RenderingOptions.AmountTaxDisplay>? = nil, template: String? = nil) {
            self.amountTaxDisplay = amountTaxDisplay
            self.template = template
        }
    }
}

extension StripeContracts3.Customers.Request.Create.Shipping {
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

extension StripeContracts3.Customers.Request.Create.Tax.ValidateLocation {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.Create.Tax {
    public enum ValidateLocation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case deferred
        case immediately
    }
}

extension StripeContracts3.Customers.Request.Create.TaxExempt {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.Create.TaxIdData.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.Create.TaxIdData {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adNrt = "ad_nrt"
        case aeTrn = "ae_trn"
        case alTin = "al_tin"
        case amTin = "am_tin"
        case aoTin = "ao_tin"
        case arCuit = "ar_cuit"
        case auAbn = "au_abn"
        case auAcn = "au_acn"
        case auArn = "au_arn"
        case auWpn = "au_wpn"
        case awTin = "aw_tin"
        case azTin = "az_tin"
        case baTin = "ba_tin"
        case bbTin = "bb_tin"
        case bdBin = "bd_bin"
        case bfIfu = "bf_ifu"
        case bgUic = "bg_uic"
        case bhVat = "bh_vat"
        case bjIfu = "bj_ifu"
        case boTin = "bo_tin"
        case brCnpj = "br_cnpj"
        case brCpf = "br_cpf"
        case bsTin = "bs_tin"
        case bwVat = "bw_vat"
        case byTin = "by_tin"
        case caBn = "ca_bn"
        case caGstHst = "ca_gst_hst"
        case caPstBc = "ca_pst_bc"
        case caPstMb = "ca_pst_mb"
        case caPstSk = "ca_pst_sk"
        case caQst = "ca_qst"
        case cdNif = "cd_nif"
        case chUid = "ch_uid"
        case chVat = "ch_vat"
        case ciVat = "ci_vat"
        case clTin = "cl_tin"
        case cmNiu = "cm_niu"
        case cnTin = "cn_tin"
        case coNit = "co_nit"
        case crTin = "cr_tin"
        case cvNif = "cv_nif"
        case czDic = "cz_dic"
        case deStn = "de_stn"
        case doRcn = "do_rcn"
        case ecRuc = "ec_ruc"
        case egTin = "eg_tin"
        case esCif = "es_cif"
        case etTin = "et_tin"
        case euOssVat = "eu_oss_vat"
        case euVat = "eu_vat"
        case foVat = "fo_vat"
        case frSiren = "fr_siren"
        case frSiret = "fr_siret"
        case frSpi = "fr_spi"
        case gbVat = "gb_vat"
        case geVat = "ge_vat"
        case ghTin = "gh_tin"
        case giTin = "gi_tin"
        case gnNif = "gn_nif"
        case hkBr = "hk_br"
        case hrOib = "hr_oib"
        case huTin = "hu_tin"
        case icNif = "ic_nif"
        case idNpwp = "id_npwp"
        case ilVat = "il_vat"
        case inGst = "in_gst"
        case isKt = "is_kt"
        case isVat = "is_vat"
        case itCf = "it_cf"
        case jpCn = "jp_cn"
        case jpRn = "jp_rn"
        case jpTrn = "jp_trn"
        case kePin = "ke_pin"
        case kgTin = "kg_tin"
        case khTin = "kh_tin"
        case krBrn = "kr_brn"
        case kzBin = "kz_bin"
        case laTin = "la_tin"
        case liUid = "li_uid"
        case liVat = "li_vat"
        case lkVat = "lk_vat"
        case maVat = "ma_vat"
        case mdCf = "md_cf"
        case mdVat = "md_vat"
        case mePib = "me_pib"
        case mkVat = "mk_vat"
        case mrNif = "mr_nif"
        case muVat = "mu_vat"
        case mxRfc = "mx_rfc"
        case myFrp = "my_frp"
        case myItn = "my_itn"
        case mySst = "my_sst"
        case mzNuit = "mz_nuit"
        case ngTin = "ng_tin"
        case noVat = "no_vat"
        case noVoec = "no_voec"
        case npPan = "np_pan"
        case nzBn = "nz_bn"
        case nzGst = "nz_gst"
        case omVat = "om_vat"
        case peRuc = "pe_ruc"
        case phTin = "ph_tin"
        case plNip = "pl_nip"
        case ptNif = "pt_nif"
        case pyRuc = "py_ruc"
        case roTin = "ro_tin"
        case rsPib = "rs_pib"
        case ruInn = "ru_inn"
        case ruKpp = "ru_kpp"
        case saVat = "sa_vat"
        case sgGst = "sg_gst"
        case sgUen = "sg_uen"
        case siTin = "si_tin"
        case smCoe = "sm_coe"
        case snNinea = "sn_ninea"
        case srFin = "sr_fin"
        case svNit = "sv_nit"
        case thVat = "th_vat"
        case tjTin = "tj_tin"
        case trTin = "tr_tin"
        case ttBir = "tt_bir"
        case ttVat = "tt_vat"
        case twVat = "tw_vat"
        case tzVat = "tz_vat"
        case uaVat = "ua_vat"
        case ugTin = "ug_tin"
        case usEin = "us_ein"
        case uyRuc = "uy_ruc"
        case uzTin = "uz_tin"
        case uzVat = "uz_vat"
        case veRif = "ve_rif"
        case vnTin = "vn_tin"
        case zaVat = "za_vat"
        case zmTin = "zm_tin"
        case zwTin = "zw_tin"
    }
}

extension StripeContracts3.Customers.Request.Create {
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

extension StripeContracts3.Customers.Request.Create {
    @Form(keys: .snake)
    public struct CashBalance: Hashable, Sendable, Form.Coded {
        public var settings: StripeContracts3.Customers.Request.Create.CashBalance.Settings?

        public init(settings: StripeContracts3.Customers.Request.Create.CashBalance.Settings? = nil) {
            self.settings = settings
        }
    }
}

extension StripeContracts3.Customers.Request.Create {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var customFields: Stripe.Change<[StripeContracts3.Customers.Request.Create.InvoiceSettings.CustomFields]>?
        public var defaultPaymentMethod: String?
        public var footer: String?
        public var renderingOptions: Stripe.Change<StripeContracts3.Customers.Request.Create.InvoiceSettings.RenderingOptions>?

        public init(
            customFields: Stripe.Change<[StripeContracts3.Customers.Request.Create.InvoiceSettings.CustomFields]>? = nil,
            defaultPaymentMethod: String? = nil,
            footer: String? = nil,
            renderingOptions: Stripe.Change<StripeContracts3.Customers.Request.Create.InvoiceSettings.RenderingOptions>? = nil
        ) {
            self.customFields = customFields
            self.defaultPaymentMethod = defaultPaymentMethod
            self.footer = footer
            self.renderingOptions = renderingOptions
        }
    }
}

extension StripeContracts3.Customers.Request.Create {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts3.Customers.Request.Create.Shipping.Address
        public var name: String
        public var phone: String?

        public init(address: StripeContracts3.Customers.Request.Create.Shipping.Address, name: String, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts3.Customers.Request.Create {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var ipAddress: Stripe.Change<String>?
        public var validateLocation: StripeContracts3.Customers.Request.Create.Tax.ValidateLocation?

        public init(ipAddress: Stripe.Change<String>? = nil, validateLocation: StripeContracts3.Customers.Request.Create.Tax.ValidateLocation? = nil) {
            self.ipAddress = ipAddress
            self.validateLocation = validateLocation
        }
    }
}

extension StripeContracts3.Customers.Request.Create {
    public enum TaxExempt: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exempt
        case none
        case reverse
    }
}

extension StripeContracts3.Customers.Request.Create {
    @Form(keys: .snake)
    public struct TaxIdData: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.Customers.Request.Create.TaxIdData.TypeValue
        public var value: String

        public init(type: StripeContracts3.Customers.Request.Create.TaxIdData.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension StripeContracts3.Customers.Reply.Get {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("customer") { return .deletedCustomer(try Stripe.DeletedCustomer.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("customer") { return .customer(try Stripe.Customer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customer(let value): try Stripe.Customer.coder.json(value)
                case .deletedCustomer(let value): try Stripe.DeletedCustomer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension StripeContracts3.Customers.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Customers.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.Request.Update.BankAccount.CustomerPaymentSourceBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.Update.BankAccount.CustomerPaymentSourceBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts3.Customers.Request.Update.BankAccount {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts3.Customers.Request.Update.BankAccount.CustomerPaymentSourceBankAccount.fields, node) { return .customerPaymentSourceBankAccount(value) }
                if let value = Stripe.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .customerPaymentSourceBankAccount(let value): try StripeContracts3.Customers.Request.Update.BankAccount.CustomerPaymentSourceBankAccount.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts3.Customers.Request.Update.BankAccount {
    @Form(keys: .snake)
    public struct CustomerPaymentSourceBankAccount: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var country: String
        public var accountHolderName: String?
        public var accountHolderType: StripeContracts3.Customers.Request.Update.BankAccount.CustomerPaymentSourceBankAccount.AccountHolderType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var object: String?
        public var routingNumber: String?

        public init(
            accountNumber: String,
            country: String,
            accountHolderName: String? = nil,
            accountHolderType: StripeContracts3.Customers.Request.Update.BankAccount.CustomerPaymentSourceBankAccount.AccountHolderType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            object: String? = nil,
            routingNumber: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.country = country
            self.accountHolderName = accountHolderName
            self.accountHolderType = accountHolderType
            self.currency = currency
            self.object = object
            self.routingNumber = routingNumber
        }
    }
}

extension StripeContracts3.Customers.Request.Update.Card.CustomerPaymentSourceCard {
    @Form(keys: .snake)
    public struct NetworkToken: Hashable, Sendable, Form.Coded {
        public var number: String?

        public init(number: String? = nil) {
            self.number = number
        }
    }
}

extension StripeContracts3.Customers.Request.Update.Card {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts3.Customers.Request.Update.Card.CustomerPaymentSourceCard.fields, node) { return .customerPaymentSourceCard(value) }
                if let value = Stripe.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .customerPaymentSourceCard(let value): try StripeContracts3.Customers.Request.Update.Card.CustomerPaymentSourceCard.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts3.Customers.Request.Update.Card {
    @Form(keys: .snake)
    public struct CustomerPaymentSourceCard: Hashable, Sendable, Form.Coded {
        public var expMonth: Int64
        public var expYear: Int64
        public var number: String
        public var addressCity: String?
        public var addressCountry: String?
        public var addressLine1: String?
        public var addressLine2: String?
        public var addressState: String?
        public var addressZip: String?
        public var cvc: String?
        public var encrypted: String?
        public var metadata: [String: String]?
        public var name: String?
        public var networkToken: StripeContracts3.Customers.Request.Update.Card.CustomerPaymentSourceCard.NetworkToken?
        public var object: String?
        public var swipeData: String?

        public init(
            expMonth: Int64,
            expYear: Int64,
            number: String,
            addressCity: String? = nil,
            addressCountry: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressState: String? = nil,
            addressZip: String? = nil,
            cvc: String? = nil,
            encrypted: String? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            networkToken: StripeContracts3.Customers.Request.Update.Card.CustomerPaymentSourceCard.NetworkToken? = nil,
            object: String? = nil,
            swipeData: String? = nil
        ) {
            self.expMonth = expMonth
            self.expYear = expYear
            self.number = number
            self.addressCity = addressCity
            self.addressCountry = addressCountry
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressState = addressState
            self.addressZip = addressZip
            self.cvc = cvc
            self.encrypted = encrypted
            self.metadata = metadata
            self.name = name
            self.networkToken = networkToken
            self.object = object
            self.swipeData = swipeData
        }
    }
}

extension StripeContracts3.Customers.Request.Update.CashBalance.Settings.ReconciliationMode {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.Update.CashBalance.Settings {
    public enum ReconciliationMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case manual
        case merchantDefault = "merchant_default"
    }
}

extension StripeContracts3.Customers.Request.Update.CashBalance {
    @Form(keys: .snake)
    public struct Settings: Hashable, Sendable, Form.Coded {
        public var reconciliationMode: StripeContracts3.Customers.Request.Update.CashBalance.Settings.ReconciliationMode?

        public init(reconciliationMode: StripeContracts3.Customers.Request.Update.CashBalance.Settings.ReconciliationMode? = nil) {
            self.reconciliationMode = reconciliationMode
        }
    }
}

extension StripeContracts3.Customers.Request.Update.InvoiceSettings.RenderingOptions.AmountTaxDisplay {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.Update.InvoiceSettings.RenderingOptions {
    public enum AmountTaxDisplay: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case excludeTax = "exclude_tax"
        case includeInclusiveTax = "include_inclusive_tax"
    }
}

extension StripeContracts3.Customers.Request.Update.InvoiceSettings {
    @Form(keys: .snake)
    public struct CustomFields: Hashable, Sendable, Form.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts3.Customers.Request.Update.InvoiceSettings {
    @Form(keys: .snake)
    public struct RenderingOptions: Hashable, Sendable, Form.Coded {
        public var amountTaxDisplay: Stripe.Change<StripeContracts3.Customers.Request.Update.InvoiceSettings.RenderingOptions.AmountTaxDisplay>?
        public var template: String?

        public init(amountTaxDisplay: Stripe.Change<StripeContracts3.Customers.Request.Update.InvoiceSettings.RenderingOptions.AmountTaxDisplay>? = nil, template: String? = nil) {
            self.amountTaxDisplay = amountTaxDisplay
            self.template = template
        }
    }
}

extension StripeContracts3.Customers.Request.Update.Shipping {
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

extension StripeContracts3.Customers.Request.Update.Tax.ValidateLocation {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.Update.Tax {
    public enum ValidateLocation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case deferred
        case immediately
    }
}

extension StripeContracts3.Customers.Request.Update.TaxExempt {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.Update {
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

extension StripeContracts3.Customers.Request.Update {
    public indirect enum BankAccount: Hashable, Sendable, Form.Coded {
        case customerPaymentSourceBankAccount(StripeContracts3.Customers.Request.Update.BankAccount.CustomerPaymentSourceBankAccount)
        case text(String)
    }
}

extension StripeContracts3.Customers.Request.Update {
    public indirect enum Card: Hashable, Sendable, Form.Coded {
        case customerPaymentSourceCard(StripeContracts3.Customers.Request.Update.Card.CustomerPaymentSourceCard)
        case text(String)
    }
}

extension StripeContracts3.Customers.Request.Update {
    @Form(keys: .snake)
    public struct CashBalance: Hashable, Sendable, Form.Coded {
        public var settings: StripeContracts3.Customers.Request.Update.CashBalance.Settings?

        public init(settings: StripeContracts3.Customers.Request.Update.CashBalance.Settings? = nil) {
            self.settings = settings
        }
    }
}

extension StripeContracts3.Customers.Request.Update {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var customFields: Stripe.Change<[StripeContracts3.Customers.Request.Update.InvoiceSettings.CustomFields]>?
        public var defaultPaymentMethod: String?
        public var footer: String?
        public var renderingOptions: Stripe.Change<StripeContracts3.Customers.Request.Update.InvoiceSettings.RenderingOptions>?

        public init(
            customFields: Stripe.Change<[StripeContracts3.Customers.Request.Update.InvoiceSettings.CustomFields]>? = nil,
            defaultPaymentMethod: String? = nil,
            footer: String? = nil,
            renderingOptions: Stripe.Change<StripeContracts3.Customers.Request.Update.InvoiceSettings.RenderingOptions>? = nil
        ) {
            self.customFields = customFields
            self.defaultPaymentMethod = defaultPaymentMethod
            self.footer = footer
            self.renderingOptions = renderingOptions
        }
    }
}

extension StripeContracts3.Customers.Request.Update {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts3.Customers.Request.Update.Shipping.Address
        public var name: String
        public var phone: String?

        public init(address: StripeContracts3.Customers.Request.Update.Shipping.Address, name: String, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts3.Customers.Request.Update {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var ipAddress: Stripe.Change<String>?
        public var validateLocation: StripeContracts3.Customers.Request.Update.Tax.ValidateLocation?

        public init(ipAddress: Stripe.Change<String>? = nil, validateLocation: StripeContracts3.Customers.Request.Update.Tax.ValidateLocation? = nil) {
            self.ipAddress = ipAddress
            self.validateLocation = validateLocation
        }
    }
}

extension StripeContracts3.Customers.Request.Update {
    public enum TaxExempt: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exempt
        case none
        case reverse
    }
}

extension StripeContracts3.Customers.Request.FundingInstructionsHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Customers.Request.FundingInstructionsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.Request.FundingInstructions.BankTransfer.RequestedAddressTypes {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.FundingInstructions.BankTransfer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.FundingInstructions.BankTransfer {
    @Form(keys: .snake)
    public struct EuBankTransfer: Hashable, Sendable, Form.Coded {
        public var country: String

        public init(country: String) {
            self.country = country
        }
    }
}

extension StripeContracts3.Customers.Request.FundingInstructions.BankTransfer {
    public enum RequestedAddressTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case iban
        case sortCode = "sort_code"
        case spei
        case zengin
    }
}

extension StripeContracts3.Customers.Request.FundingInstructions.BankTransfer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case euBankTransfer = "eu_bank_transfer"
        case gbBankTransfer = "gb_bank_transfer"
        case jpBankTransfer = "jp_bank_transfer"
        case mxBankTransfer = "mx_bank_transfer"
        case usBankTransfer = "us_bank_transfer"
    }
}

extension StripeContracts3.Customers.Request.FundingInstructions.FundingType {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.Request.FundingInstructions {
    @Form(keys: .snake)
    public struct BankTransfer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.Customers.Request.FundingInstructions.BankTransfer.TypeValue
        public var euBankTransfer: StripeContracts3.Customers.Request.FundingInstructions.BankTransfer.EuBankTransfer?
        public var requestedAddressTypes: [StripeContracts3.Customers.Request.FundingInstructions.BankTransfer.RequestedAddressTypes]?

        public init(
            type: StripeContracts3.Customers.Request.FundingInstructions.BankTransfer.TypeValue,
            euBankTransfer: StripeContracts3.Customers.Request.FundingInstructions.BankTransfer.EuBankTransfer? = nil,
            requestedAddressTypes: [StripeContracts3.Customers.Request.FundingInstructions.BankTransfer.RequestedAddressTypes]? = nil
        ) {
            self.type = type
            self.euBankTransfer = euBankTransfer
            self.requestedAddressTypes = requestedAddressTypes
        }
    }
}

extension StripeContracts3.Customers.Request.FundingInstructions {
    public enum FundingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bankTransfer = "bank_transfer"
    }
}
