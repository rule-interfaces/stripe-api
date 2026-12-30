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

extension StripeContracts1.V2.Core {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountTokens: AccountTokens.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts1.V2.Core.AccountTokens.Request.CreateHeaders,
                _ request: StripeContracts1.V2.Core.AccountTokens.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2CoreAccountToken
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2CoreAccountToken
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens: HTTP.Interface {}

extension StripeContracts1.V2.Core.AccountTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/account_tokens"
        HTTP.Header.record(StripeContracts1.V2.Core.AccountTokens.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.AccountTokens.Request.Create.self)
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/account_tokens"
        \.id
    }
}

extension StripeContracts1.V2.Core.AccountTokens {
    public enum Request {}
}

extension StripeContracts1.V2.Core.AccountTokens.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var contactEmail: String?
        public var contactPhone: String?
        public var displayName: String?
        public var identity: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity?

        @inline(never)
        public init(contactEmail: String? = nil, contactPhone: String? = nil, displayName: String? = nil, identity: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity? = nil) {
            self.contactEmail = contactEmail
            self.contactPhone = contactPhone
            self.displayName = displayName
            self.identity = identity
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.PersonsProvided.OwnershipExemptionReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "qualified_entity_exceeds_ownership_threshold": .qualifiedEntityExceedsOwnershipThreshold
            case "qualifies_as_financial_institution": .qualifiesAsFinancialInstitution
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .qualifiedEntityExceedsOwnershipThreshold: "qualified_entity_exceeds_ownership_threshold"
        case .qualifiesAsFinancialInstitution: "qualifies_as_financial_institution"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.PersonsProvided {
    public enum OwnershipExemptionReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case qualifiedEntityExceedsOwnershipThreshold
        case qualifiesAsFinancialInstitution
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.TermsOfService {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var shownAndAccepted: Bool?

        public init(shownAndAccepted: Bool? = nil) {
            self.shownAndAccepted = shownAndAccepted
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectorshipDeclaration: Hashable, Sendable, JSON.Coded {
        public var attested: Bool?

        public init(attested: Bool? = nil) {
            self.attested = attested
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipDeclaration: Hashable, Sendable, JSON.Coded {
        public var attested: Bool?

        public init(attested: Bool? = nil) {
            self.attested = attested
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonsProvided: Hashable, Sendable, JSON.Coded {
        public var directors: Bool?
        public var executives: Bool?
        public var owners: Bool?
        public var ownershipExemptionReason: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.PersonsProvided.OwnershipExemptionReason?

        public init(
            directors: Bool? = nil,
            executives: Bool? = nil,
            owners: Bool? = nil,
            ownershipExemptionReason: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.PersonsProvided.OwnershipExemptionReason? = nil
        ) {
            self.directors = directors
            self.executives = executives
            self.owners = owners
            self.ownershipExemptionReason = ownershipExemptionReason
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepresentativeDeclaration: Hashable, Sendable, JSON.Coded {
        public var attested: Bool?

        public init(attested: Bool? = nil) {
            self.attested = attested
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsOfService: Hashable, Sendable, JSON.Coded {
        public var account: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.TermsOfService.Account?

        public init(account: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.TermsOfService.Account? = nil) {
            self.account = account
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.AdditionalAddresses.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "administrative": .administrative
            case "principal_place_of_business": .principalPlaceOfBusiness
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .administrative: "administrative"
        case .principalPlaceOfBusiness: "principal_place_of_business"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.AdditionalAddresses {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case administrative
        case principalPlaceOfBusiness
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.AnnualRevenue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyLicense.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyLicense {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyMinisterialDecree.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyMinisterialDecree {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyRegistrationVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyRegistrationVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyTaxIdVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyTaxIdVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfAddress.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfAddress {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signer: Hashable, Sendable, JSON.Coded {
        public var person: String

        public init(person: String) {
            self.person = person
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signer: Hashable, Sendable, JSON.Coded {
        public var person: String

        public init(person: String) {
            self.person = person
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountOwnershipVerification: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyLicense: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyLicense.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyLicense.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyMemorandumOfAssociation: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyMinisterialDecree: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyMinisterialDecree.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyMinisterialDecree.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyRegistrationVerification: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyRegistrationVerification.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyRegistrationVerification.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyTaxIdVerification: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyTaxIdVerification.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyTaxIdVerification.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification.FrontBack
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification.TypeValue

        public init(frontBack: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification.FrontBack,
            type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfAddress: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfAddress.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfAddress.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfRegistration: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration.TypeValue
        public var signer: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration.Signer?

        public init(files: [String], signer: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration.Signer? = nil) {
            self.files = files
            self.signer = signer
            self.type = .files
        }

        private init(
            files: [String],
            type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration.TypeValue,
            signer: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration.Signer?
        ) {
            self.files = files
            self.type = type
            self.signer = signer
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProofOfUltimateBeneficialOwnership: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.TypeValue
        public var signer: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.Signer?

        public init(files: [String], signer: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.Signer? = nil) {
            self.files = files
            self.signer = signer
            self.type = .files
        }

        private init(
            files: [String],
            type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.TypeValue,
            signer: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership.Signer?
        ) {
            self.files = files
            self.type = type
            self.signer = signer
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.IdNumbers.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ae_crn": .aeCrn
            case "ae_vat": .aeVat
            case "ao_nif": .aoNif
            case "ar_cuit": .arCuit
            case "at_fn": .atFn
            case "at_stn": .atStn
            case "at_vat": .atVat
            case "au_abn": .auAbn
            case "au_acn": .auAcn
            case "au_in": .auIn
            case "az_tin": .azTin
            case "bd_etin": .bdEtin
            case "be_cbe": .beCbe
            case "be_vat": .beVat
            case "bg_uic": .bgUic
            case "bg_vat": .bgVat
            case "br_cnpj": .brCnpj
            case "ca_cn": .caCn
            case "ca_crarr": .caCrarr
            case "ca_gst_hst": .caGstHst
            case "ca_neq": .caNeq
            case "ca_rid": .caRid
            case "ch_chid": .chChid
            case "ch_uid": .chUid
            case "cr_cpj": .crCpj
            case "cr_nite": .crNite
            case "cy_he": .cyHe
            case "cy_tic": .cyTic
            case "cy_vat": .cyVat
            case "cz_ico": .czIco
            case "cz_vat": .czVat
            case "de_hrn": .deHrn
            case "de_stn": .deStn
            case "de_vat": .deVat
            case "dk_cvr": .dkCvr
            case "dk_vat": .dkVat
            case "do_rcn": .doRcn
            case "ee_rk": .eeRk
            case "ee_vat": .eeVat
            case "es_cif": .esCif
            case "es_vat": .esVat
            case "fi_vat": .fiVat
            case "fi_yt": .fiYt
            case "fr_rna": .frRna
            case "fr_siren": .frSiren
            case "fr_vat": .frVat
            case "gb_crn": .gbCrn
            case "gb_vat": .gbVat
            case "gi_crn": .giCrn
            case "gr_afm": .grAfm
            case "gr_gemi": .grGemi
            case "gr_vat": .grVat
            case "gt_nit": .gtNit
            case "hk_br": .hkBr
            case "hk_cr": .hkCr
            case "hr_mbs": .hrMbs
            case "hr_oib": .hrOib
            case "hr_vat": .hrVat
            case "hu_cjs": .huCjs
            case "hu_tin": .huTin
            case "hu_vat": .huVat
            case "ie_crn": .ieCrn
            case "ie_trn": .ieTrn
            case "ie_vat": .ieVat
            case "it_rea": .itRea
            case "it_vat": .itVat
            case "jp_cn": .jpCn
            case "kz_bin": .kzBin
            case "li_uid": .liUid
            case "lt_ccrn": .ltCcrn
            case "lt_vat": .ltVat
            case "lu_nif": .luNif
            case "lu_rcs": .luRcs
            case "lu_vat": .luVat
            case "lv_urn": .lvUrn
            case "lv_vat": .lvVat
            case "mt_crn": .mtCrn
            case "mt_tin": .mtTin
            case "mt_vat": .mtVat
            case "mx_rfc": .mxRfc
            case "my_brn": .myBrn
            case "my_coid": .myCoid
            case "my_itn": .myItn
            case "my_sst": .mySst
            case "mz_nuit": .mzNuit
            case "nl_kvk": .nlKvk
            case "nl_rsin": .nlRsin
            case "nl_vat": .nlVat
            case "no_orgnr": .noOrgnr
            case "nz_bn": .nzBn
            case "nz_ird": .nzIrd
            case "pe_ruc": .peRuc
            case "pk_ntn": .pkNtn
            case "pl_nip": .plNip
            case "pl_regon": .plRegon
            case "pl_vat": .plVat
            case "pt_vat": .ptVat
            case "ro_cui": .roCui
            case "ro_orc": .roOrc
            case "ro_vat": .roVat
            case "sa_crn": .saCrn
            case "sa_tin": .saTin
            case "se_orgnr": .seOrgnr
            case "se_vat": .seVat
            case "sg_uen": .sgUen
            case "si_msp": .siMsp
            case "si_tin": .siTin
            case "si_vat": .siVat
            case "sk_dic": .skDic
            case "sk_ico": .skIco
            case "sk_vat": .skVat
            case "th_crn": .thCrn
            case "th_prn": .thPrn
            case "th_tin": .thTin
            case "us_ein": .usEin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aeCrn: "ae_crn"
        case .aeVat: "ae_vat"
        case .aoNif: "ao_nif"
        case .arCuit: "ar_cuit"
        case .atFn: "at_fn"
        case .atStn: "at_stn"
        case .atVat: "at_vat"
        case .auAbn: "au_abn"
        case .auAcn: "au_acn"
        case .auIn: "au_in"
        case .azTin: "az_tin"
        case .bdEtin: "bd_etin"
        case .beCbe: "be_cbe"
        case .beVat: "be_vat"
        case .bgUic: "bg_uic"
        case .bgVat: "bg_vat"
        case .brCnpj: "br_cnpj"
        case .caCn: "ca_cn"
        case .caCrarr: "ca_crarr"
        case .caGstHst: "ca_gst_hst"
        case .caNeq: "ca_neq"
        case .caRid: "ca_rid"
        case .chChid: "ch_chid"
        case .chUid: "ch_uid"
        case .crCpj: "cr_cpj"
        case .crNite: "cr_nite"
        case .cyHe: "cy_he"
        case .cyTic: "cy_tic"
        case .cyVat: "cy_vat"
        case .czIco: "cz_ico"
        case .czVat: "cz_vat"
        case .deHrn: "de_hrn"
        case .deStn: "de_stn"
        case .deVat: "de_vat"
        case .dkCvr: "dk_cvr"
        case .dkVat: "dk_vat"
        case .doRcn: "do_rcn"
        case .eeRk: "ee_rk"
        case .eeVat: "ee_vat"
        case .esCif: "es_cif"
        case .esVat: "es_vat"
        case .fiVat: "fi_vat"
        case .fiYt: "fi_yt"
        case .frRna: "fr_rna"
        case .frSiren: "fr_siren"
        case .frVat: "fr_vat"
        case .gbCrn: "gb_crn"
        case .gbVat: "gb_vat"
        case .giCrn: "gi_crn"
        case .grAfm: "gr_afm"
        case .grGemi: "gr_gemi"
        case .grVat: "gr_vat"
        case .gtNit: "gt_nit"
        case .hkBr: "hk_br"
        case .hkCr: "hk_cr"
        case .hrMbs: "hr_mbs"
        case .hrOib: "hr_oib"
        case .hrVat: "hr_vat"
        case .huCjs: "hu_cjs"
        case .huTin: "hu_tin"
        case .huVat: "hu_vat"
        case .ieCrn: "ie_crn"
        case .ieTrn: "ie_trn"
        case .ieVat: "ie_vat"
        case .itRea: "it_rea"
        case .itVat: "it_vat"
        case .jpCn: "jp_cn"
        case .kzBin: "kz_bin"
        case .liUid: "li_uid"
        case .ltCcrn: "lt_ccrn"
        case .ltVat: "lt_vat"
        case .luNif: "lu_nif"
        case .luRcs: "lu_rcs"
        case .luVat: "lu_vat"
        case .lvUrn: "lv_urn"
        case .lvVat: "lv_vat"
        case .mtCrn: "mt_crn"
        case .mtTin: "mt_tin"
        case .mtVat: "mt_vat"
        case .mxRfc: "mx_rfc"
        case .myBrn: "my_brn"
        case .myCoid: "my_coid"
        case .myItn: "my_itn"
        case .mySst: "my_sst"
        case .mzNuit: "mz_nuit"
        case .nlKvk: "nl_kvk"
        case .nlRsin: "nl_rsin"
        case .nlVat: "nl_vat"
        case .noOrgnr: "no_orgnr"
        case .nzBn: "nz_bn"
        case .nzIrd: "nz_ird"
        case .peRuc: "pe_ruc"
        case .pkNtn: "pk_ntn"
        case .plNip: "pl_nip"
        case .plRegon: "pl_regon"
        case .plVat: "pl_vat"
        case .ptVat: "pt_vat"
        case .roCui: "ro_cui"
        case .roOrc: "ro_orc"
        case .roVat: "ro_vat"
        case .saCrn: "sa_crn"
        case .saTin: "sa_tin"
        case .seOrgnr: "se_orgnr"
        case .seVat: "se_vat"
        case .sgUen: "sg_uen"
        case .siMsp: "si_msp"
        case .siTin: "si_tin"
        case .siVat: "si_vat"
        case .skDic: "sk_dic"
        case .skIco: "sk_ico"
        case .skVat: "sk_vat"
        case .thCrn: "th_crn"
        case .thPrn: "th_prn"
        case .thTin: "th_tin"
        case .usEin: "us_ein"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.IdNumbers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aeCrn
        case aeVat
        case aoNif
        case arCuit
        case atFn
        case atStn
        case atVat
        case auAbn
        case auAcn
        case auIn
        case azTin
        case bdEtin
        case beCbe
        case beVat
        case bgUic
        case bgVat
        case brCnpj
        case caCn
        case caCrarr
        case caGstHst
        case caNeq
        case caRid
        case chChid
        case chUid
        case crCpj
        case crNite
        case cyHe
        case cyTic
        case cyVat
        case czIco
        case czVat
        case deHrn
        case deStn
        case deVat
        case dkCvr
        case dkVat
        case doRcn
        case eeRk
        case eeVat
        case esCif
        case esVat
        case fiVat
        case fiYt
        case frRna
        case frSiren
        case frVat
        case gbCrn
        case gbVat
        case giCrn
        case grAfm
        case grGemi
        case grVat
        case gtNit
        case hkBr
        case hkCr
        case hrMbs
        case hrOib
        case hrVat
        case huCjs
        case huTin
        case huVat
        case ieCrn
        case ieTrn
        case ieVat
        case itRea
        case itVat
        case jpCn
        case kzBin
        case liUid
        case ltCcrn
        case ltVat
        case luNif
        case luRcs
        case luVat
        case lvUrn
        case lvVat
        case mtCrn
        case mtTin
        case mtVat
        case mxRfc
        case myBrn
        case myCoid
        case myItn
        case mySst
        case mzNuit
        case nlKvk
        case nlRsin
        case nlVat
        case noOrgnr
        case nzBn
        case nzIrd
        case peRuc
        case pkNtn
        case plNip
        case plRegon
        case plVat
        case ptVat
        case roCui
        case roOrc
        case roVat
        case saCrn
        case saTin
        case seOrgnr
        case seVat
        case sgUen
        case siMsp
        case siTin
        case siVat
        case skDic
        case skIco
        case skVat
        case thCrn
        case thPrn
        case thTin
        case usEin
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.MonthlyEstimatedRevenue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptAddresses {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptAddresses {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kana: Hashable, Sendable, JSON.Coded {
        public var registeredName: String?

        public init(registeredName: String? = nil) {
            self.registeredName = registeredName
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptNames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kanji: Hashable, Sendable, JSON.Coded {
        public var registeredName: String?

        public init(registeredName: String? = nil) {
            self.registeredName = registeredName
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Structure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cooperative": .cooperative
            case "free_zone_establishment": .freeZoneEstablishment
            case "free_zone_llc": .freeZoneLlc
            case "governmental_unit": .governmentalUnit
            case "government_instrumentality": .governmentInstrumentality
            case "incorporated_association": .incorporatedAssociation
            case "incorporated_non_profit": .incorporatedNonProfit
            case "incorporated_partnership": .incorporatedPartnership
            case "limited_liability_partnership": .limitedLiabilityPartnership
            case "llc": .llc
            case "multi_member_llc": .multiMemberLlc
            case "private_company": .privateCompany
            case "private_corporation": .privateCorporation
            case "private_partnership": .privatePartnership
            case "public_company": .publicCompany
            case "public_corporation": .publicCorporation
            case "public_listed_corporation": .publicListedCorporation
            case "public_partnership": .publicPartnership
            case "registered_charity": .registeredCharity
            case "single_member_llc": .singleMemberLlc
            case "sole_establishment": .soleEstablishment
            case "sole_proprietorship": .soleProprietorship
            case "tax_exempt_government_instrumentality": .taxExemptGovernmentInstrumentality
            case "trust": .trust
            case "unincorporated_association": .unincorporatedAssociation
            case "unincorporated_non_profit": .unincorporatedNonProfit
            case "unincorporated_partnership": .unincorporatedPartnership
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cooperative: "cooperative"
        case .freeZoneEstablishment: "free_zone_establishment"
        case .freeZoneLlc: "free_zone_llc"
        case .governmentalUnit: "governmental_unit"
        case .governmentInstrumentality: "government_instrumentality"
        case .incorporatedAssociation: "incorporated_association"
        case .incorporatedNonProfit: "incorporated_non_profit"
        case .incorporatedPartnership: "incorporated_partnership"
        case .limitedLiabilityPartnership: "limited_liability_partnership"
        case .llc: "llc"
        case .multiMemberLlc: "multi_member_llc"
        case .privateCompany: "private_company"
        case .privateCorporation: "private_corporation"
        case .privatePartnership: "private_partnership"
        case .publicCompany: "public_company"
        case .publicCorporation: "public_corporation"
        case .publicListedCorporation: "public_listed_corporation"
        case .publicPartnership: "public_partnership"
        case .registeredCharity: "registered_charity"
        case .singleMemberLlc: "single_member_llc"
        case .soleEstablishment: "sole_establishment"
        case .soleProprietorship: "sole_proprietorship"
        case .taxExemptGovernmentInstrumentality: "tax_exempt_government_instrumentality"
        case .trust: "trust"
        case .unincorporatedAssociation: "unincorporated_association"
        case .unincorporatedNonProfit: "unincorporated_non_profit"
        case .unincorporatedPartnership: "unincorporated_partnership"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalAddresses: Hashable, Sendable, JSON.Coded {
        public var purpose: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.AdditionalAddresses.Purpose
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(
            purpose: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.AdditionalAddresses.Purpose,
            city: String? = nil,
            country: String? = nil,
            line1: String? = nil,
            line2: String? = nil,
            postalCode: String? = nil,
            state: String? = nil,
            town: String? = nil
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnualRevenue: Hashable, Sendable, JSON.Coded {
        public var amount: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.AnnualRevenue.Amount?
        public var fiscalYearEnd: String?

        public init(amount: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.AnnualRevenue.Amount? = nil, fiscalYearEnd: String? = nil) {
            self.amount = amount
            self.fiscalYearEnd = fiscalYearEnd
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Documents: Hashable, Sendable, JSON.Coded {
        public var bankAccountOwnershipVerification: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification?
        public var companyLicense: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyLicense?
        public var companyMemorandumOfAssociation: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation?
        public var companyMinisterialDecree: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyMinisterialDecree?
        public var companyRegistrationVerification: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyRegistrationVerification?
        public var companyTaxIdVerification: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyTaxIdVerification?
        public var primaryVerification: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification?
        public var proofOfAddress: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfAddress?
        public var proofOfRegistration: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration?
        public var proofOfUltimateBeneficialOwnership: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership?

        public init(
            bankAccountOwnershipVerification: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.BankAccountOwnershipVerification? = nil,
            companyLicense: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyLicense? = nil,
            companyMemorandumOfAssociation: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyMemorandumOfAssociation? = nil,
            companyMinisterialDecree: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyMinisterialDecree? = nil,
            companyRegistrationVerification: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyRegistrationVerification? = nil,
            companyTaxIdVerification: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.CompanyTaxIdVerification? = nil,
            primaryVerification: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.PrimaryVerification? = nil,
            proofOfAddress: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfAddress? = nil,
            proofOfRegistration: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfRegistration? = nil,
            proofOfUltimateBeneficialOwnership: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents.ProofOfUltimateBeneficialOwnership? = nil
        ) {
            self.bankAccountOwnershipVerification = bankAccountOwnershipVerification
            self.companyLicense = companyLicense
            self.companyMemorandumOfAssociation = companyMemorandumOfAssociation
            self.companyMinisterialDecree = companyMinisterialDecree
            self.companyRegistrationVerification = companyRegistrationVerification
            self.companyTaxIdVerification = companyTaxIdVerification
            self.primaryVerification = primaryVerification
            self.proofOfAddress = proofOfAddress
            self.proofOfRegistration = proofOfRegistration
            self.proofOfUltimateBeneficialOwnership = proofOfUltimateBeneficialOwnership
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdNumbers: Hashable, Sendable, JSON.Coded {
        public var type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.IdNumbers.TypeValue
        public var value: String
        public var registrar: String?

        public init(type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.IdNumbers.TypeValue, value: String, registrar: String? = nil) {
            self.type = type
            self.value = value
            self.registrar = registrar
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyEstimatedRevenue: Hashable, Sendable, JSON.Coded {
        public var amount: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.MonthlyEstimatedRevenue.Amount?

        public init(amount: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.MonthlyEstimatedRevenue.Amount? = nil) {
            self.amount = amount
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationDate: Hashable, Sendable, JSON.Coded {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptAddresses: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptAddresses.Kana?
        public var kanji: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptAddresses.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptAddresses.Kana? = nil,
            kanji: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptAddresses.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptNames: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptNames.Kana?
        public var kanji: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptNames.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptNames.Kana? = nil,
            kanji: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptNames.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails {
    public enum Structure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cooperative
        case freeZoneEstablishment
        case freeZoneLlc
        case governmentalUnit
        case governmentInstrumentality
        case incorporatedAssociation
        case incorporatedNonProfit
        case incorporatedPartnership
        case limitedLiabilityPartnership
        case llc
        case multiMemberLlc
        case privateCompany
        case privateCorporation
        case privatePartnership
        case publicCompany
        case publicCorporation
        case publicListedCorporation
        case publicPartnership
        case registeredCharity
        case singleMemberLlc
        case soleEstablishment
        case soleProprietorship
        case taxExemptGovernmentInstrumentality
        case trust
        case unincorporatedAssociation
        case unincorporatedNonProfit
        case unincorporatedPartnership
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "company": .company
            case "government_entity": .governmentEntity
            case "individual": .individual
            case "non_profit": .nonProfit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .company: "company"
        case .governmentEntity: "government_entity"
        case .individual: "individual"
        case .nonProfit: "non_profit"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.AdditionalAddresses.Purpose {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.AdditionalAddresses {
    public enum Purpose: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case registered
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.AdditionalNames.Purpose {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.AdditionalNames {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alias
        case maiden
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.CompanyAuthorization.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.CompanyAuthorization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.Passport.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.Passport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.PrimaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.PrimaryVerification {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.PrimaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.SecondaryVerification.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.SecondaryVerification {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.SecondaryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frontBack = "front_back"
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.Visa.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.Visa {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case files
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyAuthorization: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.CompanyAuthorization.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.CompanyAuthorization.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passport: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.Passport.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.Passport.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.PrimaryVerification.FrontBack
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.PrimaryVerification.TypeValue

        public init(frontBack: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.PrimaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.PrimaryVerification.FrontBack,
            type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.PrimaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecondaryVerification: Hashable, Sendable, JSON.Coded {
        public var frontBack: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.SecondaryVerification.FrontBack
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.SecondaryVerification.TypeValue

        public init(frontBack: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.SecondaryVerification.FrontBack) {
            self.frontBack = frontBack
            self.type = .frontBack
        }

        private init(
            frontBack: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.SecondaryVerification.FrontBack,
            type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.SecondaryVerification.TypeValue
        ) {
            self.frontBack = frontBack
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Visa: Hashable, Sendable, JSON.Coded {
        public var files: [String]
        public let type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.Visa.TypeValue

        public init(files: [String]) {
            self.files = files
            self.type = .files
        }

        private init(files: [String], type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.Visa.TypeValue) {
            self.files = files
            self.type = type
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.IdNumbers.TypeValue {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.IdNumbers {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.LegalGender {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.PoliticalExposure {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptAddresses {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptAddresses {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptNames {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptNames {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalAddresses: Hashable, Sendable, JSON.Coded {
        public let purpose: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.AdditionalAddresses.Purpose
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
            purpose: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.AdditionalAddresses.Purpose,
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalNames: Hashable, Sendable, JSON.Coded {
        public var purpose: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.AdditionalNames.Purpose
        public var fullName: String?
        public var givenName: String?
        public var surname: String?

        public init(
            purpose: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.AdditionalNames.Purpose,
            fullName: String? = nil,
            givenName: String? = nil,
            surname: String? = nil
        ) {
            self.purpose = purpose
            self.fullName = fullName
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual {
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Documents: Hashable, Sendable, JSON.Coded {
        public var companyAuthorization: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.CompanyAuthorization?
        public var passport: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.Passport?
        public var primaryVerification: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.PrimaryVerification?
        public var secondaryVerification: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.SecondaryVerification?
        public var visa: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.Visa?

        public init(
            companyAuthorization: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.CompanyAuthorization? = nil,
            passport: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.Passport? = nil,
            primaryVerification: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.PrimaryVerification? = nil,
            secondaryVerification: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.SecondaryVerification? = nil,
            visa: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents.Visa? = nil
        ) {
            self.companyAuthorization = companyAuthorization
            self.passport = passport
            self.primaryVerification = primaryVerification
            self.secondaryVerification = secondaryVerification
            self.visa = visa
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdNumbers: Hashable, Sendable, JSON.Coded {
        public var type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.IdNumbers.TypeValue
        public var value: String

        public init(type: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.IdNumbers.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual {
    public enum LegalGender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case female
        case male
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual {
    public enum PoliticalExposure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case existing
        case none
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relationship: Hashable, Sendable, JSON.Coded {
        public var director: Bool?
        public var executive: Bool?
        public var owner: Bool?
        public var percentOwnership: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var title: String?

        public init(director: Bool? = nil, executive: Bool? = nil, owner: Bool? = nil, percentOwnership: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, title: String? = nil) {
            self.director = director
            self.executive = executive
            self.owner = owner
            self.percentOwnership = percentOwnership
            self.title = title
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptAddresses: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptAddresses.Kana?
        public var kanji: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptAddresses.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptAddresses.Kana? = nil,
            kanji: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptAddresses.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptNames: Hashable, Sendable, JSON.Coded {
        public var kana: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptNames.Kana?
        public var kanji: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptNames.Kanji?

        public init(
            kana: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptNames.Kana? = nil,
            kanji: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptNames.Kanji? = nil
        ) {
            self.kana = kana
            self.kanji = kanji
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attestations: Hashable, Sendable, JSON.Coded {
        public var directorshipDeclaration: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.DirectorshipDeclaration?
        public var ownershipDeclaration: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.OwnershipDeclaration?
        public var personsProvided: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.PersonsProvided?
        public var representativeDeclaration: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.RepresentativeDeclaration?
        public var termsOfService: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.TermsOfService?

        public init(
            directorshipDeclaration: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.DirectorshipDeclaration? = nil,
            ownershipDeclaration: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.OwnershipDeclaration? = nil,
            personsProvided: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.PersonsProvided? = nil,
            representativeDeclaration: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.RepresentativeDeclaration? = nil,
            termsOfService: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations.TermsOfService? = nil
        ) {
            self.directorshipDeclaration = directorshipDeclaration
            self.ownershipDeclaration = ownershipDeclaration
            self.personsProvided = personsProvided
            self.representativeDeclaration = representativeDeclaration
            self.termsOfService = termsOfService
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessDetails: Hashable, Sendable, JSON.Coded {
        public var additionalAddresses: [StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.AdditionalAddresses]?
        public var address: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Address?
        public var annualRevenue: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.AnnualRevenue?
        public var documents: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents?
        public var estimatedWorkerCount: Int64?
        public var idNumbers: [StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.IdNumbers]?
        public var monthlyEstimatedRevenue: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.MonthlyEstimatedRevenue?
        public var phone: String?
        public var registeredName: String?
        public var registrationDate: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.RegistrationDate?
        public var scriptAddresses: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptAddresses?
        public var scriptNames: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptNames?
        public var structure: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Structure?

        @inline(never)
        public init(
            additionalAddresses: [StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.AdditionalAddresses]? = nil,
            address: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Address? = nil,
            annualRevenue: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.AnnualRevenue? = nil,
            documents: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Documents? = nil,
            estimatedWorkerCount: Int64? = nil,
            idNumbers: [StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.IdNumbers]? = nil,
            monthlyEstimatedRevenue: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.MonthlyEstimatedRevenue? = nil,
            phone: String? = nil,
            registeredName: String? = nil,
            registrationDate: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.RegistrationDate? = nil,
            scriptAddresses: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptAddresses? = nil,
            scriptNames: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.ScriptNames? = nil,
            structure: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails.Structure? = nil
        ) {
            self.additionalAddresses = additionalAddresses
            self.address = address
            self.annualRevenue = annualRevenue
            self.documents = documents
            self.estimatedWorkerCount = estimatedWorkerCount
            self.idNumbers = idNumbers
            self.monthlyEstimatedRevenue = monthlyEstimatedRevenue
            self.phone = phone
            self.registeredName = registeredName
            self.registrationDate = registrationDate
            self.scriptAddresses = scriptAddresses
            self.scriptNames = scriptNames
            self.structure = structure
        }
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case company
        case governmentEntity
        case individual
        case nonProfit
        case other(String)
    }
}

extension StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Individual: Hashable, Sendable, JSON.Coded {
        public var additionalAddresses: [StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.AdditionalAddresses]?
        public var additionalNames: [StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.AdditionalNames]?
        public var address: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Address?
        public var dateOfBirth: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.DateOfBirth?
        public var documents: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents?
        public var email: String?
        public var givenName: String?
        public var idNumbers: [StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.IdNumbers]?
        public var legalGender: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.LegalGender?
        public var metadata: [String: String]?
        public var nationalities: [String]?
        public var phone: String?
        public var politicalExposure: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.PoliticalExposure?
        public var relationship: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Relationship?
        public var scriptAddresses: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptAddresses?
        public var scriptNames: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptNames?
        public var surname: String?

        @inline(never)
        public init(
            additionalAddresses: [StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.AdditionalAddresses]? = nil,
            additionalNames: [StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.AdditionalNames]? = nil,
            address: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Address? = nil,
            dateOfBirth: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.DateOfBirth? = nil,
            documents: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Documents? = nil,
            email: String? = nil,
            givenName: String? = nil,
            idNumbers: [StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.IdNumbers]? = nil,
            legalGender: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.LegalGender? = nil,
            metadata: [String: String]? = nil,
            nationalities: [String]? = nil,
            phone: String? = nil,
            politicalExposure: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.PoliticalExposure? = nil,
            relationship: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.Relationship? = nil,
            scriptAddresses: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptAddresses? = nil,
            scriptNames: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual.ScriptNames? = nil,
            surname: String? = nil
        ) {
            self.additionalAddresses = additionalAddresses
            self.additionalNames = additionalNames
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

extension StripeContracts1.V2.Core.AccountTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        public var attestations: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations?
        public var businessDetails: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails?
        public var entityType: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.EntityType?
        public var individual: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual?

        @inline(never)
        public init(
            attestations: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Attestations? = nil,
            businessDetails: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.BusinessDetails? = nil,
            entityType: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.EntityType? = nil,
            individual: StripeContracts1.V2.Core.AccountTokens.Request.Create.Identity.Individual? = nil
        ) {
            self.attestations = attestations
            self.businessDetails = businessDetails
            self.entityType = entityType
            self.individual = individual
        }
    }
}
