public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxId: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.TaxId.Object
        public var type: Stripe.TaxId.TypeValue
        public var value: String
        public var country: String?
        public var customer: Stripe.Expandable<Stripe.Customer>?
        public var customerAccount: String?
        public var owner: Stripe.TaxIDsOwner?
        public var verification: Stripe.TaxIdVerification?

        public init(
            created: Int64,
            id: String,
            livemode: Bool,
            type: Stripe.TaxId.TypeValue,
            value: String,
            country: String? = nil,
            customer: Stripe.Expandable<Stripe.Customer>? = nil,
            customerAccount: String? = nil,
            owner: Stripe.TaxIDsOwner? = nil,
            verification: Stripe.TaxIdVerification? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.type = type
            self.value = value
            self.country = country
            self.customer = customer
            self.customerAccount = customerAccount
            self.owner = owner
            self.verification = verification
            self.object = .taxId
        }

        private init(
            created: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.TaxId.Object,
            type: Stripe.TaxId.TypeValue,
            value: String,
            country: String?,
            customer: Stripe.Expandable<Stripe.Customer>?,
            customerAccount: String?,
            owner: Stripe.TaxIDsOwner?,
            verification: Stripe.TaxIdVerification?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.type = type
            self.value = value
            self.country = country
            self.customer = customer
            self.customerAccount = customerAccount
            self.owner = owner
            self.verification = verification
        }
    }
}

extension Stripe.TaxId.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxId.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ad_nrt": .adNrt
            case "ae_trn": .aeTrn
            case "al_tin": .alTin
            case "am_tin": .amTin
            case "ao_tin": .aoTin
            case "ar_cuit": .arCuit
            case "au_abn": .auAbn
            case "au_acn": .auAcn
            case "au_arn": .auArn
            case "au_wpn": .auWpn
            case "aw_tin": .awTin
            case "az_tin": .azTin
            case "ba_tin": .baTin
            case "bb_tin": .bbTin
            case "bd_bin": .bdBin
            case "bf_ifu": .bfIfu
            case "bg_uic": .bgUic
            case "bh_vat": .bhVat
            case "bj_ifu": .bjIfu
            case "bo_tin": .boTin
            case "br_cnpj": .brCnpj
            case "br_cpf": .brCpf
            case "bs_tin": .bsTin
            case "bw_vat": .bwVat
            case "by_tin": .byTin
            case "ca_bn": .caBn
            case "ca_gst_hst": .caGstHst
            case "ca_pst_bc": .caPstBc
            case "ca_pst_mb": .caPstMb
            case "ca_pst_sk": .caPstSk
            case "ca_qst": .caQst
            case "cd_nif": .cdNif
            case "ch_uid": .chUid
            case "ch_vat": .chVat
            case "ci_vat": .ciVat
            case "cl_tin": .clTin
            case "cm_niu": .cmNiu
            case "cn_tin": .cnTin
            case "co_nit": .coNit
            case "cr_tin": .crTin
            case "cv_nif": .cvNif
            case "cz_dic": .czDic
            case "de_stn": .deStn
            case "do_rcn": .doRcn
            case "ec_ruc": .ecRuc
            case "eg_tin": .egTin
            case "es_cif": .esCif
            case "et_tin": .etTin
            case "eu_oss_vat": .euOssVat
            case "eu_vat": .euVat
            case "fo_vat": .foVat
            case "fr_siren": .frSiren
            case "fr_siret": .frSiret
            case "fr_spi": .frSpi
            case "gb_vat": .gbVat
            case "ge_vat": .geVat
            case "gh_tin": .ghTin
            case "gi_tin": .giTin
            case "gn_nif": .gnNif
            case "hk_br": .hkBr
            case "hr_oib": .hrOib
            case "hu_tin": .huTin
            case "ic_nif": .icNif
            case "id_npwp": .idNpwp
            case "il_vat": .ilVat
            case "in_gst": .inGst
            case "is_kt": .isKt
            case "is_vat": .isVat
            case "it_cf": .itCf
            case "jp_cn": .jpCn
            case "jp_rn": .jpRn
            case "jp_trn": .jpTrn
            case "ke_pin": .kePin
            case "kg_tin": .kgTin
            case "kh_tin": .khTin
            case "kr_brn": .krBrn
            case "kz_bin": .kzBin
            case "la_tin": .laTin
            case "li_uid": .liUid
            case "li_vat": .liVat
            case "lk_vat": .lkVat
            case "ma_vat": .maVat
            case "md_cf": .mdCf
            case "md_vat": .mdVat
            case "me_pib": .mePib
            case "mk_vat": .mkVat
            case "mr_nif": .mrNif
            case "mu_vat": .muVat
            case "mx_rfc": .mxRfc
            case "my_frp": .myFrp
            case "my_itn": .myItn
            case "my_sst": .mySst
            case "mz_nuit": .mzNuit
            case "ng_tin": .ngTin
            case "no_vat": .noVat
            case "no_voec": .noVoec
            case "np_pan": .npPan
            case "nz_bn": .nzBn
            case "nz_gst": .nzGst
            case "om_vat": .omVat
            case "pe_ruc": .peRuc
            case "ph_tin": .phTin
            case "pl_nip": .plNip
            case "pt_nif": .ptNif
            case "py_ruc": .pyRuc
            case "ro_tin": .roTin
            case "rs_pib": .rsPib
            case "ru_inn": .ruInn
            case "ru_kpp": .ruKpp
            case "sa_vat": .saVat
            case "sg_gst": .sgGst
            case "sg_uen": .sgUen
            case "si_tin": .siTin
            case "sm_coe": .smCoe
            case "sn_ninea": .snNinea
            case "sr_fin": .srFin
            case "sv_nit": .svNit
            case "th_vat": .thVat
            case "tj_tin": .tjTin
            case "tr_tin": .trTin
            case "tt_bir": .ttBir
            case "tt_vat": .ttVat
            case "tw_vat": .twVat
            case "tz_vat": .tzVat
            case "ua_vat": .uaVat
            case "ug_tin": .ugTin
            case "unknown": .unknown
            case "us_ein": .usEin
            case "uy_ruc": .uyRuc
            case "uz_tin": .uzTin
            case "uz_vat": .uzVat
            case "ve_rif": .veRif
            case "vn_tin": .vnTin
            case "za_vat": .zaVat
            case "zm_tin": .zmTin
            case "zw_tin": .zwTin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adNrt: "ad_nrt"
        case .aeTrn: "ae_trn"
        case .alTin: "al_tin"
        case .amTin: "am_tin"
        case .aoTin: "ao_tin"
        case .arCuit: "ar_cuit"
        case .auAbn: "au_abn"
        case .auAcn: "au_acn"
        case .auArn: "au_arn"
        case .auWpn: "au_wpn"
        case .awTin: "aw_tin"
        case .azTin: "az_tin"
        case .baTin: "ba_tin"
        case .bbTin: "bb_tin"
        case .bdBin: "bd_bin"
        case .bfIfu: "bf_ifu"
        case .bgUic: "bg_uic"
        case .bhVat: "bh_vat"
        case .bjIfu: "bj_ifu"
        case .boTin: "bo_tin"
        case .brCnpj: "br_cnpj"
        case .brCpf: "br_cpf"
        case .bsTin: "bs_tin"
        case .bwVat: "bw_vat"
        case .byTin: "by_tin"
        case .caBn: "ca_bn"
        case .caGstHst: "ca_gst_hst"
        case .caPstBc: "ca_pst_bc"
        case .caPstMb: "ca_pst_mb"
        case .caPstSk: "ca_pst_sk"
        case .caQst: "ca_qst"
        case .cdNif: "cd_nif"
        case .chUid: "ch_uid"
        case .chVat: "ch_vat"
        case .ciVat: "ci_vat"
        case .clTin: "cl_tin"
        case .cmNiu: "cm_niu"
        case .cnTin: "cn_tin"
        case .coNit: "co_nit"
        case .crTin: "cr_tin"
        case .cvNif: "cv_nif"
        case .czDic: "cz_dic"
        case .deStn: "de_stn"
        case .doRcn: "do_rcn"
        case .ecRuc: "ec_ruc"
        case .egTin: "eg_tin"
        case .esCif: "es_cif"
        case .etTin: "et_tin"
        case .euOssVat: "eu_oss_vat"
        case .euVat: "eu_vat"
        case .foVat: "fo_vat"
        case .frSiren: "fr_siren"
        case .frSiret: "fr_siret"
        case .frSpi: "fr_spi"
        case .gbVat: "gb_vat"
        case .geVat: "ge_vat"
        case .ghTin: "gh_tin"
        case .giTin: "gi_tin"
        case .gnNif: "gn_nif"
        case .hkBr: "hk_br"
        case .hrOib: "hr_oib"
        case .huTin: "hu_tin"
        case .icNif: "ic_nif"
        case .idNpwp: "id_npwp"
        case .ilVat: "il_vat"
        case .inGst: "in_gst"
        case .isKt: "is_kt"
        case .isVat: "is_vat"
        case .itCf: "it_cf"
        case .jpCn: "jp_cn"
        case .jpRn: "jp_rn"
        case .jpTrn: "jp_trn"
        case .kePin: "ke_pin"
        case .kgTin: "kg_tin"
        case .khTin: "kh_tin"
        case .krBrn: "kr_brn"
        case .kzBin: "kz_bin"
        case .laTin: "la_tin"
        case .liUid: "li_uid"
        case .liVat: "li_vat"
        case .lkVat: "lk_vat"
        case .maVat: "ma_vat"
        case .mdCf: "md_cf"
        case .mdVat: "md_vat"
        case .mePib: "me_pib"
        case .mkVat: "mk_vat"
        case .mrNif: "mr_nif"
        case .muVat: "mu_vat"
        case .mxRfc: "mx_rfc"
        case .myFrp: "my_frp"
        case .myItn: "my_itn"
        case .mySst: "my_sst"
        case .mzNuit: "mz_nuit"
        case .ngTin: "ng_tin"
        case .noVat: "no_vat"
        case .noVoec: "no_voec"
        case .npPan: "np_pan"
        case .nzBn: "nz_bn"
        case .nzGst: "nz_gst"
        case .omVat: "om_vat"
        case .peRuc: "pe_ruc"
        case .phTin: "ph_tin"
        case .plNip: "pl_nip"
        case .ptNif: "pt_nif"
        case .pyRuc: "py_ruc"
        case .roTin: "ro_tin"
        case .rsPib: "rs_pib"
        case .ruInn: "ru_inn"
        case .ruKpp: "ru_kpp"
        case .saVat: "sa_vat"
        case .sgGst: "sg_gst"
        case .sgUen: "sg_uen"
        case .siTin: "si_tin"
        case .smCoe: "sm_coe"
        case .snNinea: "sn_ninea"
        case .srFin: "sr_fin"
        case .svNit: "sv_nit"
        case .thVat: "th_vat"
        case .tjTin: "tj_tin"
        case .trTin: "tr_tin"
        case .ttBir: "tt_bir"
        case .ttVat: "tt_vat"
        case .twVat: "tw_vat"
        case .tzVat: "tz_vat"
        case .uaVat: "ua_vat"
        case .ugTin: "ug_tin"
        case .unknown: "unknown"
        case .usEin: "us_ein"
        case .uyRuc: "uy_ruc"
        case .uzTin: "uz_tin"
        case .uzVat: "uz_vat"
        case .veRif: "ve_rif"
        case .vnTin: "vn_tin"
        case .zaVat: "za_vat"
        case .zmTin: "zm_tin"
        case .zwTin: "zw_tin"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxId {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxId = "tax_id"
    }
}

extension Stripe.TaxId {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adNrt
        case aeTrn
        case alTin
        case amTin
        case aoTin
        case arCuit
        case auAbn
        case auAcn
        case auArn
        case auWpn
        case awTin
        case azTin
        case baTin
        case bbTin
        case bdBin
        case bfIfu
        case bgUic
        case bhVat
        case bjIfu
        case boTin
        case brCnpj
        case brCpf
        case bsTin
        case bwVat
        case byTin
        case caBn
        case caGstHst
        case caPstBc
        case caPstMb
        case caPstSk
        case caQst
        case cdNif
        case chUid
        case chVat
        case ciVat
        case clTin
        case cmNiu
        case cnTin
        case coNit
        case crTin
        case cvNif
        case czDic
        case deStn
        case doRcn
        case ecRuc
        case egTin
        case esCif
        case etTin
        case euOssVat
        case euVat
        case foVat
        case frSiren
        case frSiret
        case frSpi
        case gbVat
        case geVat
        case ghTin
        case giTin
        case gnNif
        case hkBr
        case hrOib
        case huTin
        case icNif
        case idNpwp
        case ilVat
        case inGst
        case isKt
        case isVat
        case itCf
        case jpCn
        case jpRn
        case jpTrn
        case kePin
        case kgTin
        case khTin
        case krBrn
        case kzBin
        case laTin
        case liUid
        case liVat
        case lkVat
        case maVat
        case mdCf
        case mdVat
        case mePib
        case mkVat
        case mrNif
        case muVat
        case mxRfc
        case myFrp
        case myItn
        case mySst
        case mzNuit
        case ngTin
        case noVat
        case noVoec
        case npPan
        case nzBn
        case nzGst
        case omVat
        case peRuc
        case phTin
        case plNip
        case ptNif
        case pyRuc
        case roTin
        case rsPib
        case ruInn
        case ruKpp
        case saVat
        case sgGst
        case sgUen
        case siTin
        case smCoe
        case snNinea
        case srFin
        case svNit
        case thVat
        case tjTin
        case trTin
        case ttBir
        case ttVat
        case twVat
        case tzVat
        case uaVat
        case ugTin
        case unknown
        case usEin
        case uyRuc
        case uzTin
        case uzVat
        case veRif
        case vnTin
        case zaVat
        case zmTin
        case zwTin
        case other(String)
    }
}
