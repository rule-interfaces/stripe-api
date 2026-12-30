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
import JSON
import JSON_ISO_4217
public import Stripe_Types
public import Stripe_Types_6

extension StripeContracts8.Tax {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calculations: Calculations.Interface, Sendable {
        public protocol Interface {
            var lineItems: StripeContracts8.Tax.Calculations.LineItems { get }
            func create(
                _ headers: StripeContracts8.Tax.Calculations.Request.CreateHeaders,
                _ request: StripeContracts8.Tax.Calculations.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TaxCalculation
            func get(calculation: String, _ query: StripeContracts8.Tax.Calculations.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TaxCalculation
        }
    }
}

extension StripeContracts8.Tax.Calculations: HTTP.Interface {}

extension StripeContracts8.Tax.Calculations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tax/calculations"
        HTTP.Header.record(StripeContracts8.Tax.Calculations.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Tax.Calculations.Request.Create.self)
    }
}

extension StripeContracts8.Tax.Calculations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax/calculations"
        \.calculation
        HTTP.Query.form(StripeContracts8.Tax.Calculations.Request.GetQuery.self)
    }
}

extension StripeContracts8.Tax.Calculations {
    public enum Request {}
}

extension StripeContracts8.Tax.Calculations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Calculations.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var lineItems: [StripeContracts8.Tax.Calculations.Request.Create.LineItems]
        public var customer: String?
        public var customerDetails: StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails?
        public var expand: [String]?
        public var shipFromDetails: StripeContracts8.Tax.Calculations.Request.Create.ShipFromDetails?
        public var shippingCost: StripeContracts8.Tax.Calculations.Request.Create.ShippingCost?
        public var taxDate: Int64?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            lineItems: [StripeContracts8.Tax.Calculations.Request.Create.LineItems],
            customer: String? = nil,
            customerDetails: StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails? = nil,
            expand: [String]? = nil,
            shipFromDetails: StripeContracts8.Tax.Calculations.Request.Create.ShipFromDetails? = nil,
            shippingCost: StripeContracts8.Tax.Calculations.Request.Create.ShippingCost? = nil,
            taxDate: Int64? = nil
        ) {
            self.currency = currency
            self.lineItems = lineItems
            self.customer = customer
            self.customerDetails = customerDetails
            self.expand = expand
            self.shipFromDetails = shipFromDetails
            self.shippingCost = shippingCost
            self.taxDate = taxDate
        }
    }
}

extension StripeContracts8.Tax.Calculations.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Tax.Calculations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Tax.Calculations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.AddressSource {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.TaxIds.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.TaxIds {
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

extension StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.TaxabilityOverride {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var country: String
        public var city: Stripe.Change<String>?
        public var line1: Stripe.Change<String>?
        public var line2: Stripe.Change<String>?
        public var postalCode: Stripe.Change<String>?
        public var state: Stripe.Change<String>?

        public init(
            country: String,
            city: Stripe.Change<String>? = nil,
            line1: Stripe.Change<String>? = nil,
            line2: Stripe.Change<String>? = nil,
            postalCode: Stripe.Change<String>? = nil,
            state: Stripe.Change<String>? = nil
        ) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails {
    public enum AddressSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case billing
        case shipping
    }
}

extension StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails {
    @Form(keys: .snake)
    public struct TaxIds: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.TaxIds.TypeValue
        public var value: String

        public init(type: StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.TaxIds.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails {
    public enum TaxabilityOverride: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customerExempt = "customer_exempt"
        case none
        case reverseCharge = "reverse_charge"
    }
}

extension StripeContracts8.Tax.Calculations.Request.Create.LineItems.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Calculations.Request.Create.LineItems {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
    }
}

extension StripeContracts8.Tax.Calculations.Request.Create.ShipFromDetails {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var country: String
        public var city: Stripe.Change<String>?
        public var line1: Stripe.Change<String>?
        public var line2: Stripe.Change<String>?
        public var postalCode: Stripe.Change<String>?
        public var state: Stripe.Change<String>?

        public init(
            country: String,
            city: Stripe.Change<String>? = nil,
            line1: Stripe.Change<String>? = nil,
            line2: Stripe.Change<String>? = nil,
            postalCode: Stripe.Change<String>? = nil,
            state: Stripe.Change<String>? = nil
        ) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts8.Tax.Calculations.Request.Create.ShippingCost.TaxBehavior {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Calculations.Request.Create.ShippingCost {
    public enum TaxBehavior: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case inclusive
    }
}

extension StripeContracts8.Tax.Calculations.Request.Create {
    @Form(keys: .snake)
    public struct CustomerDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.Address?
        public var addressSource: StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.AddressSource?
        public var ipAddress: String?
        public var taxIds: [StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.TaxIds]?
        public var taxabilityOverride: StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.TaxabilityOverride?

        public init(
            address: StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.Address? = nil,
            addressSource: StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.AddressSource? = nil,
            ipAddress: String? = nil,
            taxIds: [StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.TaxIds]? = nil,
            taxabilityOverride: StripeContracts8.Tax.Calculations.Request.Create.CustomerDetails.TaxabilityOverride? = nil
        ) {
            self.address = address
            self.addressSource = addressSource
            self.ipAddress = ipAddress
            self.taxIds = taxIds
            self.taxabilityOverride = taxabilityOverride
        }
    }
}

extension StripeContracts8.Tax.Calculations.Request.Create {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var metadata: [String: String]?
        public var performanceLocation: String?
        public var product: String?
        public var quantity: Int64?
        public var reference: String?
        public var taxBehavior: StripeContracts8.Tax.Calculations.Request.Create.LineItems.TaxBehavior?
        public var taxCode: String?

        public init(
            amount: Int64,
            metadata: [String: String]? = nil,
            performanceLocation: String? = nil,
            product: String? = nil,
            quantity: Int64? = nil,
            reference: String? = nil,
            taxBehavior: StripeContracts8.Tax.Calculations.Request.Create.LineItems.TaxBehavior? = nil,
            taxCode: String? = nil
        ) {
            self.amount = amount
            self.metadata = metadata
            self.performanceLocation = performanceLocation
            self.product = product
            self.quantity = quantity
            self.reference = reference
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
        }
    }
}

extension StripeContracts8.Tax.Calculations.Request.Create {
    @Form(keys: .snake)
    public struct ShipFromDetails: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts8.Tax.Calculations.Request.Create.ShipFromDetails.Address

        public init(address: StripeContracts8.Tax.Calculations.Request.Create.ShipFromDetails.Address) {
            self.address = address
        }
    }
}

extension StripeContracts8.Tax.Calculations.Request.Create {
    @Form(keys: .snake)
    public struct ShippingCost: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var shippingRate: String?
        public var taxBehavior: StripeContracts8.Tax.Calculations.Request.Create.ShippingCost.TaxBehavior?
        public var taxCode: String?

        public init(amount: Int64? = nil, shippingRate: String? = nil, taxBehavior: StripeContracts8.Tax.Calculations.Request.Create.ShippingCost.TaxBehavior? = nil, taxCode: String? = nil) {
            self.amount = amount
            self.shippingRate = shippingRate
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
        }
    }
}
