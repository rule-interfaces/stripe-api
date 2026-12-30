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
public import Stripe_Types_1
public import Stripe_Types_7

extension StripeContracts3.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaxIds: TaxIds.Interface, Sendable {
        public protocol Interface {
            func list(customer: String, _ query: StripeContracts3.Customers.TaxIds.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.Customers.TaxIds.Reply.List
            func create(
                customer: String,
                _ headers: StripeContracts3.Customers.TaxIds.Request.CreateHeaders,
                _ request: StripeContracts3.Customers.TaxIds.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TaxId
            func get(customer: String, id: String, _ query: StripeContracts3.Customers.TaxIds.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TaxId
            func delete(customer: String, id: String) async throws(Stripe.Failure) -> Stripe.DeletedTaxId
        }
    }
}

extension StripeContracts3.Customers.TaxIds: HTTP.Interface {}

extension StripeContracts3.Customers.TaxIds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "tax_ids"
        HTTP.Query.form(StripeContracts3.Customers.TaxIds.Request.ListQuery.self)
    }
}

extension StripeContracts3.Customers.TaxIds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        \.customer
        "tax_ids"
        HTTP.Header.record(StripeContracts3.Customers.TaxIds.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.Customers.TaxIds.Request.Create.self)
    }
}

extension StripeContracts3.Customers.TaxIds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "tax_ids"
        \.id
        HTTP.Query.form(StripeContracts3.Customers.TaxIds.Request.GetQuery.self)
    }
}

extension StripeContracts3.Customers.TaxIds.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/customers"
        \.customer
        "tax_ids"
        \.id
    }
}

extension StripeContracts3.Customers.TaxIds {
    public enum Request {}
}

extension StripeContracts3.Customers.TaxIds.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts3.Customers.TaxIds.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.TaxIds.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.Customers.TaxIds.Request.Create.TypeValue
        public var value: String
        public var expand: [String]?

        public init(type: StripeContracts3.Customers.TaxIds.Request.Create.TypeValue, value: String, expand: [String]? = nil) {
            self.type = type
            self.value = value
            self.expand = expand
        }
    }
}

extension StripeContracts3.Customers.TaxIds.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Customers.TaxIds {
    public enum Reply {}
}

extension StripeContracts3.Customers.TaxIds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TaxId]
        public var hasMore: Bool
        public let object: StripeContracts3.Customers.TaxIds.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TaxId], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TaxId], hasMore: Bool, object: StripeContracts3.Customers.TaxIds.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.Customers.TaxIds.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.TaxIds.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts3.Customers.TaxIds.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Customers.TaxIds.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.TaxIds.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.TaxIds.Request.Create {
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
