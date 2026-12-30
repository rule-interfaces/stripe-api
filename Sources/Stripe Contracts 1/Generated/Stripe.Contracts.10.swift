public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_4

extension StripeContracts1.V2.Core.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonTokens: PersonTokens.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ headers: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.CreateHeaders,
                _ request: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2CoreAccountPersonToken
            func get(accountId: String, id: String) async throws(Stripe.Failure) -> Stripe.V2CoreAccountPersonToken
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens: HTTP.Interface {}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/accounts"
        \.accountId
        "person_tokens"
        HTTP.Header.record(StripeContracts1.V2.Core.Accounts.PersonTokens.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.self)
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/accounts"
        \.accountId
        "person_tokens"
        \.id
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens {
    public enum Request {}
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var additionalAddresses: [StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalAddresses]?
        public var additionalNames: [StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalNames]?
        public var additionalTermsOfService: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalTermsOfService?
        public var address: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Address?
        public var dateOfBirth: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.DateOfBirth?
        public var documents: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents?
        public var email: String?
        public var givenName: String?
        public var idNumbers: [StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.IdNumbers]?
        public var legalGender: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.LegalGender?
        public var metadata: [String: String]?
        public var nationalities: [String]?
        public var phone: String?
        public var politicalExposure: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.PoliticalExposure?
        public var relationship: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Relationship?
        public var scriptAddresses: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptAddresses?
        public var scriptNames: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptNames?
        public var surname: String?

        @inline(never)
        public init(
            additionalAddresses: [StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalAddresses]? = nil,
            additionalNames: [StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalNames]? = nil,
            additionalTermsOfService: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalTermsOfService? = nil,
            address: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Address? = nil,
            dateOfBirth: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.DateOfBirth? = nil,
            documents: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents? = nil,
            email: String? = nil,
            givenName: String? = nil,
            idNumbers: [StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.IdNumbers]? = nil,
            legalGender: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.LegalGender? = nil,
            metadata: [String: String]? = nil,
            nationalities: [String]? = nil,
            phone: String? = nil,
            politicalExposure: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.PoliticalExposure? = nil,
            relationship: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Relationship? = nil,
            scriptAddresses: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptAddresses? = nil,
            scriptNames: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptNames? = nil,
            surname: String? = nil
        ) {
            self.additionalAddresses = additionalAddresses
            self.additionalNames = additionalNames
            self.additionalTermsOfService = additionalTermsOfService
            self.address = address
            self.dateOfBirth = dateOfBirth
            self.documents = documents
            self.email = email
            self.givenName = givenName
            self.idNumbers = idNumbers
            self.legalGender = legalGender
            self.metadata = metadata
            self.nationalities = nationalities
            self.phone = phone
            self.politicalExposure = politicalExposure
            self.relationship = relationship
            self.scriptAddresses = scriptAddresses
            self.scriptNames = scriptNames
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalAddresses.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalAddresses {
    public enum Purpose: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case registered
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalNames.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alias": .alias
            case "maiden": .maiden
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alias: "alias"
        case .maiden: "maiden"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalNames {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alias
        case maiden
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalTermsOfService {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var shownAndAccepted: Bool?

        public init(shownAndAccepted: Bool? = nil) {
            self.shownAndAccepted = shownAndAccepted
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.CompanyAuthorization.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.CompanyAuthorization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.Passport.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.Passport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.PrimaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.PrimaryVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrontBack: Hashable, Sendable, JSON.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.PrimaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.SecondaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.SecondaryVerification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrontBack: Hashable, Sendable, JSON.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.SecondaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.Visa.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.Visa {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyAuthorization: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.CompanyAuthorization.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.CompanyAuthorization.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passport: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.Passport.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.Passport.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.PrimaryVerification.FrontBack
        public let type: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.PrimaryVerification.TypeValue

        public init(frontBack: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.PrimaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.PrimaryVerification.FrontBack,
            type: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.PrimaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecondaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.SecondaryVerification.FrontBack
        public let type: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.SecondaryVerification.TypeValue

        public init(frontBack: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.SecondaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.SecondaryVerification.FrontBack,
            type: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.SecondaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Visa: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.Visa.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.Visa.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.IdNumbers.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ae_eid": .aeEid
            case "ao_nif": .aoNif
            case "ar_cuil": .arCuil
            case "ar_dni": .arDni
            case "at_stn": .atStn
            case "az_tin": .azTin
            case "bd_brc": .bdBrc
            case "bd_etin": .bdEtin
            case "bd_nid": .bdNid
            case "be_nrn": .beNrn
            case "bg_ucn": .bgUcn
            case "bn_nric": .bnNric
            case "br_cpf": .brCpf
            case "ca_sin": .caSin
            case "ch_oasi": .chOasi
            case "cl_rut": .clRut
            case "cn_pp": .cnPp
            case "co_nuip": .coNuip
            case "cr_ci": .crCi
            case "cr_cpf": .crCpf
            case "cr_dimex": .crDimex
            case "cr_nite": .crNite
            case "cy_tic": .cyTic
            case "cz_rc": .czRc
            case "de_stn": .deStn
            case "dk_cpr": .dkCpr
            case "do_cie": .doCie
            case "do_rcn": .doRcn
            case "ec_ci": .ecCi
            case "ee_ik": .eeIk
            case "es_nif": .esNif
            case "fi_hetu": .fiHetu
            case "fr_nir": .frNir
            case "gb_nino": .gbNino
            case "gr_afm": .grAfm
            case "gt_nit": .gtNit
            case "hk_id": .hkId
            case "hr_oib": .hrOib
            case "hu_ad": .huAd
            case "id_nik": .idNik
            case "ie_ppsn": .iePpsn
            case "is_kt": .isKt
            case "it_cf": .itCf
            case "jp_inc": .jpInc
            case "ke_pin": .kePin
            case "kz_iin": .kzIin
            case "li_peid": .liPeid
            case "lt_ak": .ltAk
            case "lu_nif": .luNif
            case "lv_pk": .lvPk
            case "mx_rfc": .mxRfc
            case "my_nric": .myNric
            case "mz_nuit": .mzNuit
            case "ng_nin": .ngNin
            case "nl_bsn": .nlBsn
            case "no_nin": .noNin
            case "nz_ird": .nzIrd
            case "pe_dni": .peDni
            case "pk_cnic": .pkCnic
            case "pk_snic": .pkSnic
            case "pl_pesel": .plPesel
            case "pt_nif": .ptNif
            case "ro_cnp": .roCnp
            case "rs_jmbg": .rsJmbg
            case "sa_tin": .saTin
            case "se_pin": .sePin
            case "sg_fin": .sgFin
            case "sg_nric": .sgNric
            case "sk_dic": .skDic
            case "th_lc": .thLc
            case "th_pin": .thPin
            case "tr_tin": .trTin
            case "us_itin": .usItin
            case "us_itin_last_4": .usItinLast4
            case "us_ssn": .usSsn
            case "us_ssn_last_4": .usSsnLast4
            case "uy_dni": .uyDni
            case "za_id": .zaId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aeEid: "ae_eid"
        case .aoNif: "ao_nif"
        case .arCuil: "ar_cuil"
        case .arDni: "ar_dni"
        case .atStn: "at_stn"
        case .azTin: "az_tin"
        case .bdBrc: "bd_brc"
        case .bdEtin: "bd_etin"
        case .bdNid: "bd_nid"
        case .beNrn: "be_nrn"
        case .bgUcn: "bg_ucn"
        case .bnNric: "bn_nric"
        case .brCpf: "br_cpf"
        case .caSin: "ca_sin"
        case .chOasi: "ch_oasi"
        case .clRut: "cl_rut"
        case .cnPp: "cn_pp"
        case .coNuip: "co_nuip"
        case .crCi: "cr_ci"
        case .crCpf: "cr_cpf"
        case .crDimex: "cr_dimex"
        case .crNite: "cr_nite"
        case .cyTic: "cy_tic"
        case .czRc: "cz_rc"
        case .deStn: "de_stn"
        case .dkCpr: "dk_cpr"
        case .doCie: "do_cie"
        case .doRcn: "do_rcn"
        case .ecCi: "ec_ci"
        case .eeIk: "ee_ik"
        case .esNif: "es_nif"
        case .fiHetu: "fi_hetu"
        case .frNir: "fr_nir"
        case .gbNino: "gb_nino"
        case .grAfm: "gr_afm"
        case .gtNit: "gt_nit"
        case .hkId: "hk_id"
        case .hrOib: "hr_oib"
        case .huAd: "hu_ad"
        case .idNik: "id_nik"
        case .iePpsn: "ie_ppsn"
        case .isKt: "is_kt"
        case .itCf: "it_cf"
        case .jpInc: "jp_inc"
        case .kePin: "ke_pin"
        case .kzIin: "kz_iin"
        case .liPeid: "li_peid"
        case .ltAk: "lt_ak"
        case .luNif: "lu_nif"
        case .lvPk: "lv_pk"
        case .mxRfc: "mx_rfc"
        case .myNric: "my_nric"
        case .mzNuit: "mz_nuit"
        case .ngNin: "ng_nin"
        case .nlBsn: "nl_bsn"
        case .noNin: "no_nin"
        case .nzIrd: "nz_ird"
        case .peDni: "pe_dni"
        case .pkCnic: "pk_cnic"
        case .pkSnic: "pk_snic"
        case .plPesel: "pl_pesel"
        case .ptNif: "pt_nif"
        case .roCnp: "ro_cnp"
        case .rsJmbg: "rs_jmbg"
        case .saTin: "sa_tin"
        case .sePin: "se_pin"
        case .sgFin: "sg_fin"
        case .sgNric: "sg_nric"
        case .skDic: "sk_dic"
        case .thLc: "th_lc"
        case .thPin: "th_pin"
        case .trTin: "tr_tin"
        case .usItin: "us_itin"
        case .usItinLast4: "us_itin_last_4"
        case .usSsn: "us_ssn"
        case .usSsnLast4: "us_ssn_last_4"
        case .uyDni: "uy_dni"
        case .zaId: "za_id"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.IdNumbers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aeEid
        case aoNif
        case arCuil
        case arDni
        case atStn
        case azTin
        case bdBrc
        case bdEtin
        case bdNid
        case beNrn
        case bgUcn
        case bnNric
        case brCpf
        case caSin
        case chOasi
        case clRut
        case cnPp
        case coNuip
        case crCi
        case crCpf
        case crDimex
        case crNite
        case cyTic
        case czRc
        case deStn
        case dkCpr
        case doCie
        case doRcn
        case ecCi
        case eeIk
        case esNif
        case fiHetu
        case frNir
        case gbNino
        case grAfm
        case gtNit
        case hkId
        case hrOib
        case huAd
        case idNik
        case iePpsn
        case isKt
        case itCf
        case jpInc
        case kePin
        case kzIin
        case liPeid
        case ltAk
        case luNif
        case lvPk
        case mxRfc
        case myNric
        case mzNuit
        case ngNin
        case nlBsn
        case noNin
        case nzIrd
        case peDni
        case pkCnic
        case pkSnic
        case plPesel
        case ptNif
        case roCnp
        case rsJmbg
        case saTin
        case sePin
        case sgFin
        case sgNric
        case skDic
        case thLc
        case thPin
        case trTin
        case usItin
        case usItinLast4
        case usSsn
        case usSsnLast4
        case uyDni
        case zaId
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.LegalGender {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "female": .female
            case "male": .male
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .female: "female"
        case .male: "male"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.PoliticalExposure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "existing": .existing
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .existing: "existing"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptAddresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var givenName: String?
        public var surname: String?

        public init(givenName: String? = nil, surname: String? = nil) {
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var givenName: String?
        public var surname: String?

        public init(givenName: String? = nil, surname: String? = nil) {
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalAddresses: Hashable, Sendable, JSON.Coded {
        public let purpose: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalAddresses.Purpose
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
            self.purpose = .registered
        }

        private init(
            purpose: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalAddresses.Purpose,
            city: String?,
            country: String?,
            line1: String?,
            line2: String?,
            postalCode: String?,
            state: String?,
            town: String?
        ) {
            self.purpose = purpose
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalNames: Hashable, Sendable, JSON.Coded {
        public var purpose: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalNames.Purpose
        public var fullName: String?
        public var givenName: String?
        public var surname: String?

        public init(purpose: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalNames.Purpose, fullName: String? = nil, givenName: String? = nil, surname: String? = nil) {
            self.purpose = purpose
            self.fullName = fullName
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalTermsOfService: Hashable, Sendable, JSON.Coded {
        public var account: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalTermsOfService.Account?

        public init(account: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.AdditionalTermsOfService.Account? = nil) {
            self.account = account
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateOfBirth: Hashable, Sendable, JSON.Coded {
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

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Documents: Hashable, Sendable, JSON.Coded {
        public var companyAuthorization: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.CompanyAuthorization?
        public var passport: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.Passport?
        public var primaryVerification: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.PrimaryVerification?
        public var secondaryVerification: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.SecondaryVerification?
        public var visa: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.Visa?

        public init(
            companyAuthorization: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.CompanyAuthorization? = nil,
            passport: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.Passport? = nil,
            primaryVerification: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.PrimaryVerification? = nil,
            secondaryVerification: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.SecondaryVerification? = nil,
            visa: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.Documents.Visa? = nil
        ) {
            self.companyAuthorization = companyAuthorization
            self.passport = passport
            self.primaryVerification = primaryVerification
            self.secondaryVerification = secondaryVerification
            self.visa = visa
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdNumbers: Hashable, Sendable, JSON.Coded {
        public var type: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.IdNumbers.TypeValue
        public var value: String

        public init(type: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.IdNumbers.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create {
    public enum LegalGender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case female
        case male
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create {
    public enum PoliticalExposure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case existing
        case none
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relationship: Hashable, Sendable, JSON.Coded {
        public var authorizer: Bool?
        public var director: Bool?
        public var executive: Bool?
        public var legalGuardian: Bool?
        public var owner: Bool?
        public var percentOwnership: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var representative: Bool?
        public var title: String?

        public init(
            authorizer: Bool? = nil,
            director: Bool? = nil,
            executive: Bool? = nil,
            legalGuardian: Bool? = nil,
            owner: Bool? = nil,
            percentOwnership: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            representative: Bool? = nil,
            title: String? = nil
        ) {
            self.authorizer = authorizer
            self.director = director
            self.executive = executive
            self.legalGuardian = legalGuardian
            self.owner = owner
            self.percentOwnership = percentOwnership
            self.representative = representative
            self.title = title
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptAddresses: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptAddresses.Kana?
        public var kanji: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptAddresses.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptAddresses.Kana? = nil,
            kanji: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptAddresses.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptNames: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptNames.Kana?
        public var kanji: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptNames.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptNames.Kana? = nil,
            kanji: StripeContracts1.V2.Core.Accounts.PersonTokens.Request.Create.ScriptNames.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}
