public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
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
import JSON
import JSON_Decimal
import JSON_ISO_4217
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts4.Invoices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreatePreview: CreatePreview.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts4.Invoices.CreatePreview.Request.CreateHeaders,
                _ request: StripeContracts4.Invoices.CreatePreview.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.Invoice
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview: HTTP.Interface {}

extension StripeContracts4.Invoices.CreatePreview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices/create_preview"
        HTTP.Header.record(StripeContracts4.Invoices.CreatePreview.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts4.Invoices.CreatePreview.Request.Create.self)
    }
}

extension StripeContracts4.Invoices.CreatePreview {
    public enum Request {}
}

extension StripeContracts4.Invoices.CreatePreview.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var automaticTax: StripeContracts4.Invoices.CreatePreview.Request.Create.AutomaticTax?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customer: String?
        public var customerAccount: String?
        public var customerDetails: StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails?
        public var discounts: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.Discounts]>?
        public var expand: [String]?
        public var invoiceItems: [StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems]?
        public var issuer: StripeContracts4.Invoices.CreatePreview.Request.Create.Issuer?
        public var onBehalfOf: Stripe.Change<String>?
        public var previewMode: StripeContracts4.Invoices.CreatePreview.Request.Create.PreviewMode?
        public var schedule: String?
        public var scheduleDetails: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails?
        public var subscription: String?
        public var subscriptionDetails: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails?

        @inline(never)
        public init(
            automaticTax: StripeContracts4.Invoices.CreatePreview.Request.Create.AutomaticTax? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            customerDetails: StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails? = nil,
            discounts: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.Discounts]>? = nil,
            expand: [String]? = nil,
            invoiceItems: [StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems]? = nil,
            issuer: StripeContracts4.Invoices.CreatePreview.Request.Create.Issuer? = nil,
            onBehalfOf: Stripe.Change<String>? = nil,
            previewMode: StripeContracts4.Invoices.CreatePreview.Request.Create.PreviewMode? = nil,
            schedule: String? = nil,
            scheduleDetails: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails? = nil,
            subscription: String? = nil,
            subscriptionDetails: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails? = nil
        ) {
            self.automaticTax = automaticTax
            self.currency = currency
            self.customer = customer
            self.customerAccount = customerAccount
            self.customerDetails = customerDetails
            self.discounts = discounts
            self.expand = expand
            self.invoiceItems = invoiceItems
            self.issuer = issuer
            self.onBehalfOf = onBehalfOf
            self.previewMode = previewMode
            self.schedule = schedule
            self.scheduleDetails = scheduleDetails
            self.subscription = subscription
            self.subscriptionDetails = subscriptionDetails
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Invoices.CreatePreview.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.Shipping {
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

extension StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.TaxExempt {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.TaxIds.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.TaxIds {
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

extension StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails {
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

extension StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails {
    @Form(keys: .snake)
    public struct Shipping: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.Shipping.Address
        public var name: String
        public var phone: String?

        public init(address: StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.Shipping.Address, name: String, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails {
    @Form(keys: .snake)
    public struct Tax: Hashable, Sendable, Form.Coded {
        public var ipAddress: Stripe.Change<String>?

        public init(ipAddress: Stripe.Change<String>? = nil) {
            self.ipAddress = ipAddress
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails {
    public enum TaxExempt: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exempt
        case none
        case reverse
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails {
    @Form(keys: .snake)
    public struct TaxIds: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.TaxIds.TypeValue
        public var value: String

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.TaxIds.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems {
    @Form(keys: .snake)
    public struct Period: Hashable, Sendable, Form.Coded {
        public var end: Int64
        public var start: Int64

        public init(end: Int64, start: Int64) {
            self.end = end
            self.start = start
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var taxBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            taxBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.PreviewMode {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode.Flexible.ProrationDiscounts {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode.Flexible {
    public enum ProrationDiscounts: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case included
        case itemized
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode {
    @Form(keys: .snake)
    public struct Flexible: Hashable, Sendable, Form.Coded {
        public var prorationDiscounts: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode.Flexible.ProrationDiscounts?

        public init(prorationDiscounts: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode.Flexible.ProrationDiscounts? = nil) {
            self.prorationDiscounts = prorationDiscounts
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case classic
        case flexible
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.EndBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.PauseAt.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.PauseAt {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case now
        case timestamp
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case pauseAt = "pause_at"
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case itemCurrentPeriodStart = "item_current_period_start"
        case none
        case pauseAt = "pause_at"
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor {
    @Form(keys: .snake)
    public struct OutstandingUsageThrough: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough.TypeValue?

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor {
    @Form(keys: .snake)
    public struct UnusedTimeFrom: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom.TypeValue?

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.InvoicingBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings {
    @Form(keys: .snake)
    public struct BillFor: Hashable, Sendable, Form.Coded {
        public var outstandingUsageThrough: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough?
        public var unusedTimeFrom: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom?

        public init(
            outstandingUsageThrough: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor.OutstandingUsageThrough? = nil,
            unusedTimeFrom: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor.UnusedTimeFrom? = nil
        ) {
            self.outstandingUsageThrough = outstandingUsageThrough
            self.unusedTimeFrom = unusedTimeFrom
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings {
    public enum InvoicingBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoice
        case pendingInvoiceItem = "pending_invoice_item"
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause {
    @Form(keys: .snake)
    public struct PauseAt: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.PauseAt.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.PauseAt.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause {
    @Form(keys: .snake)
    public struct Settings: Hashable, Sendable, Form.Coded {
        public var billFor: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor?
        public var invoicingBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.InvoicingBehavior?
        public var type: String?

        public init(
            billFor: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.BillFor? = nil,
            invoicingBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings.InvoicingBehavior? = nil,
            type: String? = nil
        ) {
            self.billFor = billFor
            self.invoicingBehavior = invoicingBehavior
            self.type = type
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt.Duration.Interval {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt.Duration {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt {
    @Form(keys: .snake)
    public struct Duration: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt.Duration.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt.Duration.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case duration
        case now
        case timestamp
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings.BillingCycleAnchor {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings.PaymentBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings {
    public enum BillingCycleAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case resumeAt = "resume_at"
        case unchanged
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings {
    public enum PaymentBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case resumeOnPaymentAttempt = "resume_on_payment_attempt"
        case resumeOnPaymentSuccess = "resume_on_payment_success"
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume {
    @Form(keys: .snake)
    public struct ResumeAt: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt.TypeValue
        public var duration: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt.Duration?
        public var timestamp: Int64?

        public init(
            type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt.TypeValue,
            duration: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt.Duration? = nil,
            timestamp: Int64? = nil
        ) {
            self.type = type
            self.duration = duration
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume {
    @Form(keys: .snake)
    public struct Settings: Hashable, Sendable, Form.Coded {
        public var billingCycleAnchor: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings.BillingCycleAnchor?
        public var paymentBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings.PaymentBehavior?
        public var prorationBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings.ProrationBehavior?

        public init(
            billingCycleAnchor: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings.BillingCycleAnchor? = nil,
            paymentBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings.PaymentBehavior? = nil,
            prorationBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings.ProrationBehavior? = nil
        ) {
            self.billingCycleAnchor = billingCycleAnchor
            self.paymentBehavior = paymentBehavior
            self.prorationBehavior = prorationBehavior
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules {
    @Form(keys: .snake)
    public struct Pause: Hashable, Sendable, Form.Coded {
        public var pauseAt: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.PauseAt?
        public var settings: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings?

        public init(
            pauseAt: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.PauseAt? = nil,
            settings: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause.Settings? = nil
        ) {
            self.pauseAt = pauseAt
            self.settings = settings
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules {
    @Form(keys: .snake)
    public struct Resume: Hashable, Sendable, Form.Coded {
        public var resumeAt: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt?
        public var settings: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings?

        public init(
            resumeAt: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.ResumeAt? = nil,
            settings: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume.Settings? = nil
        ) {
            self.resumeAt = resumeAt
            self.settings = settings
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period.End.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period.End {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case minItemPeriodEnd = "min_item_period_end"
        case phaseEnd = "phase_end"
        case timestamp
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period.Start.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period.Start {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case maxItemPeriodStart = "max_item_period_start"
        case phaseStart = "phase_start"
        case timestamp
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period {
    @Form(keys: .snake)
    public struct End: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period.End.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period.End.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period {
    @Form(keys: .snake)
    public struct Start: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period.Start.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period.Start.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems {
    @Form(keys: .snake)
    public struct Period: Hashable, Sendable, Form.Coded {
        public var end: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period.End
        public var start: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period.Start

        public init(
            end: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period.End,
            start: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period.Start
        ) {
            self.end = end
            self.start = start
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var taxBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            taxBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AutomaticTax.Liability.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AutomaticTax.Liability {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AutomaticTax {
    @Form(keys: .snake)
    public struct Liability: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AutomaticTax.Liability.TypeValue
        public var account: String?

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AutomaticTax.Liability.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.BillingCycleAnchor {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.CollectionMethod {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Duration.Interval {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Duration {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.EndDate {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if let value = Stripe.read(String.fields, node) { return .now(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .now(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.InvoiceSettings.Issuer.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.InvoiceSettings.Issuer {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case `self`
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.InvoiceSettings {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.InvoiceSettings.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.InvoiceSettings.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var usageGte: Int64

        public init(usageGte: Int64) {
            self.usageGte = usageGte
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var recurring: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData.Recurring
        public var taxBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            recurring: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData.Recurring,
            taxBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.StartDate {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if let value = Stripe.read(String.fields, node) { return .now(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .now(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.TrialEnd {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if let value = Stripe.read(String.fields, node) { return .now(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .now(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    @Form(keys: .snake)
    public struct AddInvoiceItems: Hashable, Sendable, Form.Coded {
        public var discountable: Bool?
        public var discounts: [StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Discounts]?
        public var metadata: [String: String]?
        public var period: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period?
        public var price: String?
        public var priceData: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            discountable: Bool? = nil,
            discounts: [StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Discounts]? = nil,
            metadata: [String: String]? = nil,
            period: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.Period? = nil,
            price: String? = nil,
            priceData: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.discountable = discountable
            self.discounts = discounts
            self.metadata = metadata
            self.period = period
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    public enum BillingCycleAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case phaseStart = "phase_start"
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var amountGte: Int64?
        public var resetBillingCycleAnchor: Bool?

        public init(amountGte: Int64? = nil, resetBillingCycleAnchor: Bool? = nil) {
            self.amountGte = amountGte
            self.resetBillingCycleAnchor = resetBillingCycleAnchor
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    public enum CollectionMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeAutomatically = "charge_automatically"
        case sendInvoice = "send_invoice"
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    @Form(keys: .snake)
    public struct Duration: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Duration.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Duration.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    public indirect enum EndDate: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case now(String)
        case other(String)
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    @Form(keys: .snake)
    public struct InvoiceSettings: Hashable, Sendable, Form.Coded {
        public var accountTaxIds: Stripe.Change<[String]>?
        public var daysUntilDue: Int64?
        public var issuer: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.InvoiceSettings.Issuer?

        public init(
            accountTaxIds: Stripe.Change<[String]>? = nil,
            daysUntilDue: Int64? = nil,
            issuer: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.InvoiceSettings.Issuer? = nil
        ) {
            self.accountTaxIds = accountTaxIds
            self.daysUntilDue = daysUntilDue
            self.issuer = issuer
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    @Form(keys: .snake)
    public struct Items: Hashable, Sendable, Form.Coded {
        public var billingThresholds: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.BillingThresholds>?
        public var discounts: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.Discounts]>?
        public var metadata: [String: String]?
        public var price: String?
        public var priceData: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            billingThresholds: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.BillingThresholds>? = nil,
            discounts: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.Discounts]>? = nil,
            metadata: [String: String]? = nil,
            price: String? = nil,
            priceData: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.billingThresholds = billingThresholds
            self.discounts = discounts
            self.metadata = metadata
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    public indirect enum StartDate: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case now(String)
        case other(String)
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    @Form(keys: .snake)
    public struct TransferData: Hashable, Sendable, Form.Coded {
        public var destination: String
        public var amountPercent: Double?

        public init(destination: String, amountPercent: Double? = nil) {
            self.destination = destination
            self.amountPercent = amountPercent
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases {
    public indirect enum TrialEnd: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case now(String)
        case other(String)
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails {
    @Form(keys: .snake)
    public struct BillingMode: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode.TypeValue
        public var flexible: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode.Flexible?

        public init(
            type: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode.TypeValue,
            flexible: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode.Flexible? = nil
        ) {
            self.type = type
            self.flexible = flexible
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails {
    public enum EndBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cancel
        case release
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails {
    @Form(keys: .snake)
    public struct PauseSchedules: Hashable, Sendable, Form.Coded {
        public var key: String?
        public var pause: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause?
        public var resume: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume>?

        public init(
            key: String? = nil,
            pause: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Pause? = nil,
            resume: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules.Resume>? = nil
        ) {
            self.key = key
            self.pause = pause
            self.resume = resume
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails {
    @Form(keys: .snake)
    public struct Phases: Hashable, Sendable, Form.Coded {
        public var items: [StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items]
        public var addInvoiceItems: [StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems]?
        public var applicationFeePercent: Double?
        public var automaticTax: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AutomaticTax?
        public var billingCycleAnchor: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.BillingCycleAnchor?
        public var billingThresholds: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.BillingThresholds>?
        public var collectionMethod: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.CollectionMethod?
        public var defaultPaymentMethod: String?
        public var defaultTaxRates: Stripe.Change<[String]>?
        public var description: Stripe.Change<String>?
        public var discounts: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Discounts]>?
        public var duration: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Duration?
        public var endDate: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.EndDate?
        public var invoiceSettings: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.InvoiceSettings?
        public var metadata: [String: String]?
        public var onBehalfOf: String?
        public var prorationBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.ProrationBehavior?
        public var startDate: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.StartDate?
        public var transferData: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.TransferData?
        public var trial: Bool?
        public var trialEnd: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.TrialEnd?

        public init(
            items: [StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Items],
            addInvoiceItems: [StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AddInvoiceItems]? = nil,
            applicationFeePercent: Double? = nil,
            automaticTax: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.AutomaticTax? = nil,
            billingCycleAnchor: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.BillingCycleAnchor? = nil,
            billingThresholds: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.BillingThresholds>? = nil,
            collectionMethod: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.CollectionMethod? = nil,
            defaultPaymentMethod: String? = nil,
            defaultTaxRates: Stripe.Change<[String]>? = nil,
            description: Stripe.Change<String>? = nil,
            discounts: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Discounts]>? = nil,
            duration: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.Duration? = nil,
            endDate: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.EndDate? = nil,
            invoiceSettings: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.InvoiceSettings? = nil,
            metadata: [String: String]? = nil,
            onBehalfOf: String? = nil,
            prorationBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.ProrationBehavior? = nil,
            startDate: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.StartDate? = nil,
            transferData: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.TransferData? = nil,
            trial: Bool? = nil,
            trialEnd: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases.TrialEnd? = nil
        ) {
            self.items = items
            self.addInvoiceItems = addInvoiceItems
            self.applicationFeePercent = applicationFeePercent
            self.automaticTax = automaticTax
            self.billingCycleAnchor = billingCycleAnchor
            self.billingThresholds = billingThresholds
            self.collectionMethod = collectionMethod
            self.defaultPaymentMethod = defaultPaymentMethod
            self.defaultTaxRates = defaultTaxRates
            self.description = description
            self.discounts = discounts
            self.duration = duration
            self.endDate = endDate
            self.invoiceSettings = invoiceSettings
            self.metadata = metadata
            self.onBehalfOf = onBehalfOf
            self.prorationBehavior = prorationBehavior
            self.startDate = startDate
            self.transferData = transferData
            self.trial = trial
            self.trialEnd = trialEnd
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingCycleAnchor.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingCycleAnchor {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case now
        case timestamp
        case unchanged
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode.Flexible.ProrationDiscounts {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode.Flexible {
    public enum ProrationDiscounts: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case included
        case itemized
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode {
    @Form(keys: .snake)
    public struct Flexible: Hashable, Sendable, Form.Coded {
        public var prorationDiscounts: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode.Flexible.ProrationDiscounts?

        public init(prorationDiscounts: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode.Flexible.ProrationDiscounts? = nil) {
            self.prorationDiscounts = prorationDiscounts
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case classic
        case flexible
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.AppliesTo.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.AppliesTo {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case price
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil.Duration.Interval {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil.Duration {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil {
    @Form(keys: .snake)
    public struct Duration: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil.Duration.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil.Duration.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case duration
        case timestamp
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules {
    @Form(keys: .snake)
    public struct AppliesTo: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.AppliesTo.TypeValue
        public var price: String?

        public init(price: String? = nil) {
            self.price = price
            self.type = .price
        }

        private init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.AppliesTo.TypeValue, price: String?) {
            self.type = type
            self.price = price
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules {
    @Form(keys: .snake)
    public struct BillUntil: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil.TypeValue
        public var duration: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil.Duration?
        public var timestamp: Int64?

        public init(
            type: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil.TypeValue,
            duration: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil.Duration? = nil,
            timestamp: Int64? = nil
        ) {
            self.type = type
            self.duration = duration
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.CancelAt.Choice {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.CancelAt {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if let value = Stripe.read(StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.CancelAt.Choice.fields, node) { return .choice(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .choice(let value): try StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.CancelAt.Choice.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.CancelAt {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case maxBilledUntil = "max_billed_until"
        case maxPeriodEnd = "max_period_end"
        case minPeriodEnd = "min_period_end"
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData.Recurring.Interval {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData.Recurring {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
        case week
        case year
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var interval: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData.Recurring.Interval
        public var intervalCount: Int64?

        public init(interval: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData.Recurring.Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items {
    @Form(keys: .snake)
    public struct BillingThresholds: Hashable, Sendable, Form.Coded {
        public var usageGte: Int64

        public init(usageGte: Int64) {
            self.usageGte = usageGte
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items {
    @Form(keys: .snake)
    public struct CurrentTrial: Hashable, Sendable, Form.Coded {
        public var trialOffer: String

        public init(trialOffer: String) {
            self.trialOffer = trialOffer
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items {
    @Form(keys: .snake)
    public struct PriceData: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var product: String
        public var recurring: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData.Recurring
        public var taxBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData.TaxBehavior?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            product: String,
            recurring: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData.Recurring,
            taxBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData.TaxBehavior? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.currency = currency
            self.product = product
            self.recurring = recurring
            self.taxBehavior = taxBehavior
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor.OutstandingUsageThrough.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor.OutstandingUsageThrough {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case now
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor.UnusedTimeFrom.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor.UnusedTimeFrom {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case itemCurrentPeriodStart = "item_current_period_start"
        case none
        case now
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor {
    @Form(keys: .snake)
    public struct OutstandingUsageThrough: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor.OutstandingUsageThrough.TypeValue

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor.OutstandingUsageThrough.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor {
    @Form(keys: .snake)
    public struct UnusedTimeFrom: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor.UnusedTimeFrom.TypeValue

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor.UnusedTimeFrom.TypeValue) {
            self.type = type
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.InvoicingBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause {
    @Form(keys: .snake)
    public struct BillFor: Hashable, Sendable, Form.Coded {
        public var outstandingUsageThrough: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor.OutstandingUsageThrough?
        public var unusedTimeFrom: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor.UnusedTimeFrom?

        public init(
            outstandingUsageThrough: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor.OutstandingUsageThrough? = nil,
            unusedTimeFrom: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor.UnusedTimeFrom? = nil
        ) {
            self.outstandingUsageThrough = outstandingUsageThrough
            self.unusedTimeFrom = unusedTimeFrom
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause {
    public enum InvoicingBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoice
        case pendingInvoiceItem = "pending_invoice_item"
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.ProrationBehavior {
    public var description: String { rawValue }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.TrialEnd {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .now(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .now(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails {
    @Form(keys: .snake)
    public struct BillingCycleAnchor: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingCycleAnchor.TypeValue
        public var timestamp: Int64?

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingCycleAnchor.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails {
    @Form(keys: .snake)
    public struct BillingMode: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode.TypeValue
        public var flexible: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode.Flexible?

        public init(
            type: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode.TypeValue,
            flexible: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode.Flexible? = nil
        ) {
            self.type = type
            self.flexible = flexible
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails {
    @Form(keys: .snake)
    public struct BillingSchedules: Hashable, Sendable, Form.Coded {
        public var appliesTo: [StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.AppliesTo]?
        public var billUntil: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil?
        public var key: String?

        public init(
            appliesTo: [StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.AppliesTo]? = nil,
            billUntil: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules.BillUntil? = nil,
            key: String? = nil
        ) {
            self.appliesTo = appliesTo
            self.billUntil = billUntil
            self.key = key
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails {
    public indirect enum CancelAt: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case choice(StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.CancelAt.Choice)
        case other(String)
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails {
    @Form(keys: .snake)
    public struct Items: Hashable, Sendable, Form.Coded {
        public var billingThresholds: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.BillingThresholds>?
        public var clearUsage: Bool?
        public var currentTrial: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.CurrentTrial?
        public var deleted: Bool?
        public var discounts: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.Discounts]>?
        public var id: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var price: String?
        public var priceData: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData?
        public var quantity: Int64?
        public var taxRates: Stripe.Change<[String]>?

        public init(
            billingThresholds: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.BillingThresholds>? = nil,
            clearUsage: Bool? = nil,
            currentTrial: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.CurrentTrial? = nil,
            deleted: Bool? = nil,
            discounts: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.Discounts]>? = nil,
            id: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            price: String? = nil,
            priceData: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items.PriceData? = nil,
            quantity: Int64? = nil,
            taxRates: Stripe.Change<[String]>? = nil
        ) {
            self.billingThresholds = billingThresholds
            self.clearUsage = clearUsage
            self.currentTrial = currentTrial
            self.deleted = deleted
            self.discounts = discounts
            self.id = id
            self.metadata = metadata
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails {
    @Form(keys: .snake)
    public struct Pause: Hashable, Sendable, Form.Coded {
        public var billFor: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor?
        public var invoicingBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.InvoicingBehavior?
        public var type: String?

        public init(
            billFor: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.BillFor? = nil,
            invoicingBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause.InvoicingBehavior? = nil,
            type: String? = nil
        ) {
            self.billFor = billFor
            self.invoicingBehavior = invoicingBehavior
            self.type = type
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails {
    public enum ProrationBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alwaysInvoice = "always_invoice"
        case createProrations = "create_prorations"
        case none
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails {
    public indirect enum TrialEnd: Hashable, Sendable, Form.Coded {
        case now(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create {
    @Form(keys: .snake)
    public struct AutomaticTax: Hashable, Sendable, Form.Coded {
        public var enabled: Bool
        public var liability: StripeContracts4.Invoices.CreatePreview.Request.Create.AutomaticTax.Liability?

        public init(enabled: Bool, liability: StripeContracts4.Invoices.CreatePreview.Request.Create.AutomaticTax.Liability? = nil) {
            self.enabled = enabled
            self.liability = liability
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create {
    @Form(keys: .snake)
    public struct CustomerDetails: Hashable, Sendable, Form.Coded {
        public var address: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.Address>?
        public var shipping: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.Shipping>?
        public var tax: StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.Tax?
        public var taxExempt: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.TaxExempt>?
        public var taxIds: [StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.TaxIds]?

        public init(
            address: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.Address>? = nil,
            shipping: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.Shipping>? = nil,
            tax: StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.Tax? = nil,
            taxExempt: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.TaxExempt>? = nil,
            taxIds: [StripeContracts4.Invoices.CreatePreview.Request.Create.CustomerDetails.TaxIds]? = nil
        ) {
            self.address = address
            self.shipping = shipping
            self.tax = tax
            self.taxExempt = taxExempt
            self.taxIds = taxIds
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var coupon: String?
        public var discount: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, discount: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create {
    @Form(keys: .snake)
    public struct InvoiceItems: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var description: String?
        public var discountable: Bool?
        public var discounts: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.Discounts]>?
        public var invoiceitem: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var period: StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.Period?
        public var price: String?
        public var priceData: StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.PriceData?
        public var quantity: Int64?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var taxBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.TaxBehavior?
        public var taxCode: Stripe.Change<String>?
        public var taxRates: Stripe.Change<[String]>?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            amount: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            description: String? = nil,
            discountable: Bool? = nil,
            discounts: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.Discounts]>? = nil,
            invoiceitem: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            period: StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.Period? = nil,
            price: String? = nil,
            priceData: StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.PriceData? = nil,
            quantity: Int64? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            taxBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.InvoiceItems.TaxBehavior? = nil,
            taxCode: Stripe.Change<String>? = nil,
            taxRates: Stripe.Change<[String]>? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.description = description
            self.discountable = discountable
            self.discounts = discounts
            self.invoiceitem = invoiceitem
            self.metadata = metadata
            self.period = period
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
            self.quantityDecimal = quantityDecimal
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.taxRates = taxRates
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create {
    @Form(keys: .snake)
    public struct Issuer: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.Invoices.CreatePreview.Request.Create.Issuer.TypeValue
        public var account: String?

        public init(type: StripeContracts4.Invoices.CreatePreview.Request.Create.Issuer.TypeValue, account: String? = nil) {
            self.type = type
            self.account = account
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create {
    public enum PreviewMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case next
        case recurring
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create {
    @Form(keys: .snake)
    public struct ScheduleDetails: Hashable, Sendable, Form.Coded {
        public var billingMode: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode?
        public var endBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.EndBehavior?
        public var pauseSchedules: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules]>?
        public var phases: [StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases]?
        public var prorationBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.ProrationBehavior?

        public init(
            billingMode: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.BillingMode? = nil,
            endBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.EndBehavior? = nil,
            pauseSchedules: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.PauseSchedules]>? = nil,
            phases: [StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.Phases]? = nil,
            prorationBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.ScheduleDetails.ProrationBehavior? = nil
        ) {
            self.billingMode = billingMode
            self.endBehavior = endBehavior
            self.pauseSchedules = pauseSchedules
            self.phases = phases
            self.prorationBehavior = prorationBehavior
        }
    }
}

extension StripeContracts4.Invoices.CreatePreview.Request.Create {
    @Form(keys: .snake)
    public struct SubscriptionDetails: Hashable, Sendable, Form.Coded {
        public var billingCycleAnchor: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingCycleAnchor?
        public var billingMode: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode?
        public var billingSchedules: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules]>?
        public var cancelAt: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.CancelAt>?
        public var cancelAtPeriodEnd: Bool?
        public var cancelNow: Bool?
        public var defaultTaxRates: Stripe.Change<[String]>?
        public var items: [StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items]?
        public var metadata: Stripe.Change<[String: String]>?
        public var pause: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause?
        public var prorationBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.ProrationBehavior?
        public var prorationDate: Int64?
        public var resumeAt: String?
        public var startDate: Int64?
        public var trialEnd: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.TrialEnd?

        public init(
            billingCycleAnchor: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingCycleAnchor? = nil,
            billingMode: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingMode? = nil,
            billingSchedules: Stripe.Change<[StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.BillingSchedules]>? = nil,
            cancelAt: Stripe.Change<StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.CancelAt>? = nil,
            cancelAtPeriodEnd: Bool? = nil,
            cancelNow: Bool? = nil,
            defaultTaxRates: Stripe.Change<[String]>? = nil,
            items: [StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Items]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            pause: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.Pause? = nil,
            prorationBehavior: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.ProrationBehavior? = nil,
            prorationDate: Int64? = nil,
            resumeAt: String? = nil,
            startDate: Int64? = nil,
            trialEnd: StripeContracts4.Invoices.CreatePreview.Request.Create.SubscriptionDetails.TrialEnd? = nil
        ) {
            self.billingCycleAnchor = billingCycleAnchor
            self.billingMode = billingMode
            self.billingSchedules = billingSchedules
            self.cancelAt = cancelAt
            self.cancelAtPeriodEnd = cancelAtPeriodEnd
            self.cancelNow = cancelNow
            self.defaultTaxRates = defaultTaxRates
            self.items = items
            self.metadata = metadata
            self.pause = pause
            self.prorationBehavior = prorationBehavior
            self.prorationDate = prorationDate
            self.resumeAt = resumeAt
            self.startDate = startDate
            self.trialEnd = trialEnd
        }
    }
}
