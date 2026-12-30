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
public import Stripe_Types_7

extension StripeContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: StripeContracts9.Tokens.Request.CreateHeaders, _ request: StripeContracts9.Tokens.Request.Create) async throws(Stripe.Failure) -> Stripe.Token
            func get(token: String, _ query: StripeContracts9.Tokens.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Token
        }
    }
}

extension StripeContracts9.Tokens: HTTP.Interface {}

extension StripeContracts9.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tokens"
        HTTP.Header.record(StripeContracts9.Tokens.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.Tokens.Request.Create.self)
    }
}

extension StripeContracts9.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tokens"
        \.token
        HTTP.Query.form(StripeContracts9.Tokens.Request.GetQuery.self)
    }
}

extension StripeContracts9.Tokens {
    public enum Request {}
}

extension StripeContracts9.Tokens.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Tokens.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var account: StripeContracts9.Tokens.Request.Create.Account?
        public var bankAccount: StripeContracts9.Tokens.Request.Create.BankAccount?
        public var card: StripeContracts9.Tokens.Request.Create.Card?
        public var customer: String?
        public var cvcUpdate: StripeContracts9.Tokens.Request.Create.CvcUpdate?
        public var expand: [String]?
        public var person: StripeContracts9.Tokens.Request.Create.Person?
        public var pii: StripeContracts9.Tokens.Request.Create.Pii?

        @inline(never)
        public init(
            account: StripeContracts9.Tokens.Request.Create.Account? = nil,
            bankAccount: StripeContracts9.Tokens.Request.Create.BankAccount? = nil,
            card: StripeContracts9.Tokens.Request.Create.Card? = nil,
            customer: String? = nil,
            cvcUpdate: StripeContracts9.Tokens.Request.Create.CvcUpdate? = nil,
            expand: [String]? = nil,
            person: StripeContracts9.Tokens.Request.Create.Person? = nil,
            pii: StripeContracts9.Tokens.Request.Create.Pii? = nil
        ) {
            self.account = account
            self.bankAccount = bankAccount
            self.card = card
            self.customer = customer
            self.cvcUpdate = cvcUpdate
            self.expand = expand
            self.person = person
            self.pii = pii
        }
    }
}

extension StripeContracts9.Tokens.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Tokens.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Tokens.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Account.BusinessType {
    public var description: String { rawValue }
}

extension StripeContracts9.Tokens.Request.Create.Account.Company.OwnershipExemptionReason {
    public var description: String { rawValue }
}

extension StripeContracts9.Tokens.Request.Create.Account.Company.Structure {
    public var description: String { rawValue }
}

extension StripeContracts9.Tokens.Request.Create.Account.Company.Verification {
    @Form(keys: .snake)
    public struct Document: Hashable, Sendable, Form.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Account.Company {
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

extension StripeContracts9.Tokens.Request.Create.Account.Company {
    @Form(keys: .snake)
    public struct AddressKana: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.Tokens.Request.Create.Account.Company {
    @Form(keys: .snake)
    public struct AddressKanji: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.Tokens.Request.Create.Account.Company {
    @Form(keys: .snake)
    public struct AdministrativeAddress: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.Tokens.Request.Create.Account.Company {
    @Form(keys: .snake)
    public struct DirectorshipDeclaration: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Account.Company {
    @Form(keys: .snake)
    public struct OwnershipDeclaration: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Account.Company {
    public enum OwnershipExemptionReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case qualifiedEntityExceedsOwnershipThreshold = "qualified_entity_exceeds_ownership_threshold"
        case qualifiesAsFinancialInstitution = "qualifies_as_financial_institution"
    }
}

extension StripeContracts9.Tokens.Request.Create.Account.Company {
    @Form(keys: .snake)
    public struct PhysicalAddress: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.Tokens.Request.Create.Account.Company {
    @Form(keys: .snake)
    public struct PrincipalPlaceOfBusiness: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.Tokens.Request.Create.Account.Company {
    @Form(keys: .snake)
    public struct RegistrationDate: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.Tokens.Request.Create.Account.Company {
    @Form(keys: .snake)
    public struct RepresentativeDeclaration: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Account.Company {
    public enum Structure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case freeZoneEstablishment = "free_zone_establishment"
        case freeZoneLlc = "free_zone_llc"
        case governmentInstrumentality = "government_instrumentality"
        case governmentalUnit = "governmental_unit"
        case incorporatedNonProfit = "incorporated_non_profit"
        case incorporatedPartnership = "incorporated_partnership"
        case limitedLiabilityPartnership = "limited_liability_partnership"
        case llc
        case multiMemberLlc = "multi_member_llc"
        case privateCompany = "private_company"
        case privateCorporation = "private_corporation"
        case privatePartnership = "private_partnership"
        case publicCompany = "public_company"
        case publicCorporation = "public_corporation"
        case publicPartnership = "public_partnership"
        case registeredCharity = "registered_charity"
        case singleMemberLlc = "single_member_llc"
        case soleEstablishment = "sole_establishment"
        case soleProprietorship = "sole_proprietorship"
        case taxExemptGovernmentInstrumentality = "tax_exempt_government_instrumentality"
        case unincorporatedAssociation = "unincorporated_association"
        case unincorporatedNonProfit = "unincorporated_non_profit"
        case unincorporatedPartnership = "unincorporated_partnership"
    }
}

extension StripeContracts9.Tokens.Request.Create.Account.Company {
    @Form(keys: .snake)
    public struct Verification: Hashable, Sendable, Form.Coded {
        public var document: StripeContracts9.Tokens.Request.Create.Account.Company.Verification.Document?

        public init(document: StripeContracts9.Tokens.Request.Create.Account.Company.Verification.Document? = nil) {
            self.document = document
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Account.Individual.PoliticalExposure {
    public var description: String { rawValue }
}

extension StripeContracts9.Tokens.Request.Create.Account.Individual.Verification {
    @Form(keys: .snake)
    public struct AdditionalDocument: Hashable, Sendable, Form.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Account.Individual.Verification {
    @Form(keys: .snake)
    public struct Document: Hashable, Sendable, Form.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Account.Individual {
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

extension StripeContracts9.Tokens.Request.Create.Account.Individual {
    @Form(keys: .snake)
    public struct AddressKana: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.Tokens.Request.Create.Account.Individual {
    @Form(keys: .snake)
    public struct AddressKanji: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.Tokens.Request.Create.Account.Individual {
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

extension StripeContracts9.Tokens.Request.Create.Account.Individual {
    public enum PoliticalExposure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case existing
        case none
    }
}

extension StripeContracts9.Tokens.Request.Create.Account.Individual {
    @Form(keys: .snake)
    public struct RegisteredAddress: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.Tokens.Request.Create.Account.Individual {
    @Form(keys: .snake)
    public struct Relationship: Hashable, Sendable, Form.Coded {
        public var director: Bool?
        public var executive: Bool?
        public var owner: Bool?
        public var percentOwnership: Stripe.Change<Double>?
        public var title: String?

        public init(director: Bool? = nil, executive: Bool? = nil, owner: Bool? = nil, percentOwnership: Stripe.Change<Double>? = nil, title: String? = nil) {
            self.director = director
            self.executive = executive
            self.owner = owner
            self.percentOwnership = percentOwnership
            self.title = title
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Account.Individual {
    @Form(keys: .snake)
    public struct Verification: Hashable, Sendable, Form.Coded {
        public var additionalDocument: StripeContracts9.Tokens.Request.Create.Account.Individual.Verification.AdditionalDocument?
        public var document: StripeContracts9.Tokens.Request.Create.Account.Individual.Verification.Document?

        public init(
            additionalDocument: StripeContracts9.Tokens.Request.Create.Account.Individual.Verification.AdditionalDocument? = nil,
            document: StripeContracts9.Tokens.Request.Create.Account.Individual.Verification.Document? = nil
        ) {
            self.additionalDocument = additionalDocument
            self.document = document
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Account {
    public enum BusinessType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case governmentEntity = "government_entity"
        case individual
        case nonProfit = "non_profit"
    }
}

extension StripeContracts9.Tokens.Request.Create.Account {
    @Form(keys: .snake)
    public struct Company: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts9.Tokens.Request.Create.Account.Company.Address?
        public var addressKana: StripeContracts9.Tokens.Request.Create.Account.Company.AddressKana?
        public var addressKanji: StripeContracts9.Tokens.Request.Create.Account.Company.AddressKanji?
        public var administrativeAddress: StripeContracts9.Tokens.Request.Create.Account.Company.AdministrativeAddress?
        public var directorsProvided: Bool?
        public var directorshipDeclaration: StripeContracts9.Tokens.Request.Create.Account.Company.DirectorshipDeclaration?
        public var executivesProvided: Bool?
        public var exportLicenseId: String?
        public var exportPurposeCode: String?
        public var name: String?
        public var nameKana: String?
        public var nameKanji: String?
        public var ownersProvided: Bool?
        public var ownershipDeclaration: StripeContracts9.Tokens.Request.Create.Account.Company.OwnershipDeclaration?
        public var ownershipDeclarationShownAndSigned: Bool?
        public var ownershipExemptionReason: Stripe.Change<StripeContracts9.Tokens.Request.Create.Account.Company.OwnershipExemptionReason>?
        public var phone: String?
        public var physicalAddress: StripeContracts9.Tokens.Request.Create.Account.Company.PhysicalAddress?
        public var principalPlaceOfBusiness: StripeContracts9.Tokens.Request.Create.Account.Company.PrincipalPlaceOfBusiness?
        public var registrationDate: Stripe.Change<StripeContracts9.Tokens.Request.Create.Account.Company.RegistrationDate>?
        public var registrationNumber: String?
        public var representativeDeclaration: StripeContracts9.Tokens.Request.Create.Account.Company.RepresentativeDeclaration?
        public var structure: Stripe.Change<StripeContracts9.Tokens.Request.Create.Account.Company.Structure>?
        public var taxId: String?
        public var taxIdRegistrar: String?
        public var vatId: String?
        public var verification: StripeContracts9.Tokens.Request.Create.Account.Company.Verification?

        @inline(never)
        public init(
            address: StripeContracts9.Tokens.Request.Create.Account.Company.Address? = nil,
            addressKana: StripeContracts9.Tokens.Request.Create.Account.Company.AddressKana? = nil,
            addressKanji: StripeContracts9.Tokens.Request.Create.Account.Company.AddressKanji? = nil,
            administrativeAddress: StripeContracts9.Tokens.Request.Create.Account.Company.AdministrativeAddress? = nil,
            directorsProvided: Bool? = nil,
            directorshipDeclaration: StripeContracts9.Tokens.Request.Create.Account.Company.DirectorshipDeclaration? = nil,
            executivesProvided: Bool? = nil,
            exportLicenseId: String? = nil,
            exportPurposeCode: String? = nil,
            name: String? = nil,
            nameKana: String? = nil,
            nameKanji: String? = nil,
            ownersProvided: Bool? = nil,
            ownershipDeclaration: StripeContracts9.Tokens.Request.Create.Account.Company.OwnershipDeclaration? = nil,
            ownershipDeclarationShownAndSigned: Bool? = nil,
            ownershipExemptionReason: Stripe.Change<StripeContracts9.Tokens.Request.Create.Account.Company.OwnershipExemptionReason>? = nil,
            phone: String? = nil,
            physicalAddress: StripeContracts9.Tokens.Request.Create.Account.Company.PhysicalAddress? = nil,
            principalPlaceOfBusiness: StripeContracts9.Tokens.Request.Create.Account.Company.PrincipalPlaceOfBusiness? = nil,
            registrationDate: Stripe.Change<StripeContracts9.Tokens.Request.Create.Account.Company.RegistrationDate>? = nil,
            registrationNumber: String? = nil,
            representativeDeclaration: StripeContracts9.Tokens.Request.Create.Account.Company.RepresentativeDeclaration? = nil,
            structure: Stripe.Change<StripeContracts9.Tokens.Request.Create.Account.Company.Structure>? = nil,
            taxId: String? = nil,
            taxIdRegistrar: String? = nil,
            vatId: String? = nil,
            verification: StripeContracts9.Tokens.Request.Create.Account.Company.Verification? = nil
        ) {
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.administrativeAddress = administrativeAddress
            self.directorsProvided = directorsProvided
            self.directorshipDeclaration = directorshipDeclaration
            self.executivesProvided = executivesProvided
            self.exportLicenseId = exportLicenseId
            self.exportPurposeCode = exportPurposeCode
            self.name = name
            self.nameKana = nameKana
            self.nameKanji = nameKanji
            self.ownersProvided = ownersProvided
            self.ownershipDeclaration = ownershipDeclaration
            self.ownershipDeclarationShownAndSigned = ownershipDeclarationShownAndSigned
            self.ownershipExemptionReason = ownershipExemptionReason
            self.phone = phone
            self.physicalAddress = physicalAddress
            self.principalPlaceOfBusiness = principalPlaceOfBusiness
            self.registrationDate = registrationDate
            self.registrationNumber = registrationNumber
            self.representativeDeclaration = representativeDeclaration
            self.structure = structure
            self.taxId = taxId
            self.taxIdRegistrar = taxIdRegistrar
            self.vatId = vatId
            self.verification = verification
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Account {
    @Form(keys: .snake)
    public struct Individual: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts9.Tokens.Request.Create.Account.Individual.Address?
        public var addressKana: StripeContracts9.Tokens.Request.Create.Account.Individual.AddressKana?
        public var addressKanji: StripeContracts9.Tokens.Request.Create.Account.Individual.AddressKanji?
        public var dob: Stripe.Change<StripeContracts9.Tokens.Request.Create.Account.Individual.Dob>?
        public var email: String?
        public var firstName: String?
        public var firstNameKana: String?
        public var firstNameKanji: String?
        public var fullNameAliases: Stripe.Change<[String]>?
        public var gender: String?
        public var idNumber: String?
        public var idNumberSecondary: String?
        public var lastName: String?
        public var lastNameKana: String?
        public var lastNameKanji: String?
        public var maidenName: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var phone: String?
        public var politicalExposure: StripeContracts9.Tokens.Request.Create.Account.Individual.PoliticalExposure?
        public var registeredAddress: StripeContracts9.Tokens.Request.Create.Account.Individual.RegisteredAddress?
        public var relationship: StripeContracts9.Tokens.Request.Create.Account.Individual.Relationship?
        @Named("ssn_last_4")
        public var ssnLast4: String?
        public var verification: StripeContracts9.Tokens.Request.Create.Account.Individual.Verification?

        @inline(never)
        public init(
            address: StripeContracts9.Tokens.Request.Create.Account.Individual.Address? = nil,
            addressKana: StripeContracts9.Tokens.Request.Create.Account.Individual.AddressKana? = nil,
            addressKanji: StripeContracts9.Tokens.Request.Create.Account.Individual.AddressKanji? = nil,
            dob: Stripe.Change<StripeContracts9.Tokens.Request.Create.Account.Individual.Dob>? = nil,
            email: String? = nil,
            firstName: String? = nil,
            firstNameKana: String? = nil,
            firstNameKanji: String? = nil,
            fullNameAliases: Stripe.Change<[String]>? = nil,
            gender: String? = nil,
            idNumber: String? = nil,
            idNumberSecondary: String? = nil,
            lastName: String? = nil,
            lastNameKana: String? = nil,
            lastNameKanji: String? = nil,
            maidenName: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            phone: String? = nil,
            politicalExposure: StripeContracts9.Tokens.Request.Create.Account.Individual.PoliticalExposure? = nil,
            registeredAddress: StripeContracts9.Tokens.Request.Create.Account.Individual.RegisteredAddress? = nil,
            relationship: StripeContracts9.Tokens.Request.Create.Account.Individual.Relationship? = nil,
            ssnLast4: String? = nil,
            verification: StripeContracts9.Tokens.Request.Create.Account.Individual.Verification? = nil
        ) {
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.dob = dob
            self.email = email
            self.firstName = firstName
            self.firstNameKana = firstNameKana
            self.firstNameKanji = firstNameKanji
            self.fullNameAliases = fullNameAliases
            self.gender = gender
            self.idNumber = idNumber
            self.idNumberSecondary = idNumberSecondary
            self.lastName = lastName
            self.lastNameKana = lastNameKana
            self.lastNameKanji = lastNameKanji
            self.maidenName = maidenName
            self.metadata = metadata
            self.phone = phone
            self.politicalExposure = politicalExposure
            self.registeredAddress = registeredAddress
            self.relationship = relationship
            self.ssnLast4 = ssnLast4
            self.verification = verification
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.BankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts9.Tokens.Request.Create.BankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts9.Tokens.Request.Create.BankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts9.Tokens.Request.Create.BankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case futsu
        case savings
        case toza
    }
}

extension StripeContracts9.Tokens.Request.Create.Card.CreditCardSpecs.Networks.Preferred {
    public var description: String { rawValue }
}

extension StripeContracts9.Tokens.Request.Create.Card.CreditCardSpecs.Networks {
    public enum Preferred: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cartesBancaires = "cartes_bancaires"
        case mastercard
        case visa
    }
}

extension StripeContracts9.Tokens.Request.Create.Card.CreditCardSpecs {
    @Form(keys: .snake)
    public struct Networks: Hashable, Sendable, Form.Coded {
        public var preferred: StripeContracts9.Tokens.Request.Create.Card.CreditCardSpecs.Networks.Preferred?

        public init(preferred: StripeContracts9.Tokens.Request.Create.Card.CreditCardSpecs.Networks.Preferred? = nil) {
            self.preferred = preferred
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Card {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts9.Tokens.Request.Create.Card.CreditCardSpecs.fields, node) { return .creditCardSpecs(value) }
                if let value = Stripe.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .creditCardSpecs(let value): try StripeContracts9.Tokens.Request.Create.Card.CreditCardSpecs.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts9.Tokens.Request.Create.Card {
    @Form(keys: .snake)
    public struct CreditCardSpecs: Hashable, Sendable, Form.Coded {
        public var expMonth: String
        public var expYear: String
        public var number: String
        public var addressCity: String?
        public var addressCountry: String?
        public var addressLine1: String?
        public var addressLine2: String?
        public var addressState: String?
        public var addressZip: String?
        public var currency: String?
        public var cvc: String?
        public var name: String?
        public var networks: StripeContracts9.Tokens.Request.Create.Card.CreditCardSpecs.Networks?

        public init(
            expMonth: String,
            expYear: String,
            number: String,
            addressCity: String? = nil,
            addressCountry: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressState: String? = nil,
            addressZip: String? = nil,
            currency: String? = nil,
            cvc: String? = nil,
            name: String? = nil,
            networks: StripeContracts9.Tokens.Request.Create.Card.CreditCardSpecs.Networks? = nil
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
            self.currency = currency
            self.cvc = cvc
            self.name = name
            self.networks = networks
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Person.AdditionalTosAcceptances {
    @Form(keys: .snake)
    public struct Account: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: Stripe.Change<String>?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: Stripe.Change<String>? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Person.Documents {
    @Form(keys: .snake)
    public struct CompanyAuthorization: Hashable, Sendable, Form.Coded {
        public var files: [Stripe.Change<String>]?

        public init(files: [Stripe.Change<String>]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Person.Documents {
    @Form(keys: .snake)
    public struct Passport: Hashable, Sendable, Form.Coded {
        public var files: [Stripe.Change<String>]?

        public init(files: [Stripe.Change<String>]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Person.Documents {
    @Form(keys: .snake)
    public struct Visa: Hashable, Sendable, Form.Coded {
        public var files: [Stripe.Change<String>]?

        public init(files: [Stripe.Change<String>]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Person.PoliticalExposure {
    public var description: String { rawValue }
}

extension StripeContracts9.Tokens.Request.Create.Person.UsCfpbData.EthnicityDetails.Ethnicity {
    public var description: String { rawValue }
}

extension StripeContracts9.Tokens.Request.Create.Person.UsCfpbData.EthnicityDetails {
    public enum Ethnicity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cuban
        case hispanicOrLatino = "hispanic_or_latino"
        case mexican
        case notHispanicOrLatino = "not_hispanic_or_latino"
        case otherHispanicOrLatino = "other_hispanic_or_latino"
        case preferNotToAnswer = "prefer_not_to_answer"
        case puertoRican = "puerto_rican"
    }
}

extension StripeContracts9.Tokens.Request.Create.Person.UsCfpbData.RaceDetails.Race {
    public var description: String { rawValue }
}

extension StripeContracts9.Tokens.Request.Create.Person.UsCfpbData.RaceDetails {
    public enum Race: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case africanAmerican = "african_american"
        case americanIndianOrAlaskaNative = "american_indian_or_alaska_native"
        case asian
        case asianIndian = "asian_indian"
        case blackOrAfricanAmerican = "black_or_african_american"
        case chinese
        case ethiopian
        case filipino
        case guamanianOrChamorro = "guamanian_or_chamorro"
        case haitian
        case jamaican
        case japanese
        case korean
        case nativeHawaiian = "native_hawaiian"
        case nativeHawaiianOrOtherPacificIslander = "native_hawaiian_or_other_pacific_islander"
        case nigerian
        case otherAsian = "other_asian"
        case otherBlackOrAfricanAmerican = "other_black_or_african_american"
        case otherPacificIslander = "other_pacific_islander"
        case preferNotToAnswer = "prefer_not_to_answer"
        case samoan
        case somali
        case vietnamese
        case white
    }
}

extension StripeContracts9.Tokens.Request.Create.Person.UsCfpbData {
    @Form(keys: .snake)
    public struct EthnicityDetails: Hashable, Sendable, Form.Coded {
        public var ethnicity: [StripeContracts9.Tokens.Request.Create.Person.UsCfpbData.EthnicityDetails.Ethnicity]?
        public var ethnicityOther: String?

        public init(ethnicity: [StripeContracts9.Tokens.Request.Create.Person.UsCfpbData.EthnicityDetails.Ethnicity]? = nil, ethnicityOther: String? = nil) {
            self.ethnicity = ethnicity
            self.ethnicityOther = ethnicityOther
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Person.UsCfpbData {
    @Form(keys: .snake)
    public struct RaceDetails: Hashable, Sendable, Form.Coded {
        public var race: [StripeContracts9.Tokens.Request.Create.Person.UsCfpbData.RaceDetails.Race]?
        public var raceOther: String?

        public init(race: [StripeContracts9.Tokens.Request.Create.Person.UsCfpbData.RaceDetails.Race]? = nil, raceOther: String? = nil) {
            self.race = race
            self.raceOther = raceOther
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Person.Verification {
    @Form(keys: .snake)
    public struct AdditionalDocument: Hashable, Sendable, Form.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Person.Verification {
    @Form(keys: .snake)
    public struct Document: Hashable, Sendable, Form.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Person {
    @Form(keys: .snake)
    public struct AdditionalTosAcceptances: Hashable, Sendable, Form.Coded {
        public var account: StripeContracts9.Tokens.Request.Create.Person.AdditionalTosAcceptances.Account?

        public init(account: StripeContracts9.Tokens.Request.Create.Person.AdditionalTosAcceptances.Account? = nil) {
            self.account = account
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Person {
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

extension StripeContracts9.Tokens.Request.Create.Person {
    @Form(keys: .snake)
    public struct AddressKana: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.Tokens.Request.Create.Person {
    @Form(keys: .snake)
    public struct AddressKanji: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.Tokens.Request.Create.Person {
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

extension StripeContracts9.Tokens.Request.Create.Person {
    @Form(keys: .snake)
    public struct Documents: Hashable, Sendable, Form.Coded {
        public var companyAuthorization: StripeContracts9.Tokens.Request.Create.Person.Documents.CompanyAuthorization?
        public var passport: StripeContracts9.Tokens.Request.Create.Person.Documents.Passport?
        public var visa: StripeContracts9.Tokens.Request.Create.Person.Documents.Visa?

        public init(
            companyAuthorization: StripeContracts9.Tokens.Request.Create.Person.Documents.CompanyAuthorization? = nil,
            passport: StripeContracts9.Tokens.Request.Create.Person.Documents.Passport? = nil,
            visa: StripeContracts9.Tokens.Request.Create.Person.Documents.Visa? = nil
        ) {
            self.companyAuthorization = companyAuthorization
            self.passport = passport
            self.visa = visa
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Person {
    public enum PoliticalExposure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case existing
        case none
    }
}

extension StripeContracts9.Tokens.Request.Create.Person {
    @Form(keys: .snake)
    public struct RegisteredAddress: Hashable, Sendable, Form.Coded {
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

extension StripeContracts9.Tokens.Request.Create.Person {
    @Form(keys: .snake)
    public struct Relationship: Hashable, Sendable, Form.Coded {
        public var authorizer: Bool?
        public var director: Bool?
        public var executive: Bool?
        public var legalGuardian: Bool?
        public var owner: Bool?
        public var percentOwnership: Stripe.Change<Double>?
        public var representative: Bool?
        public var title: String?

        public init(
            authorizer: Bool? = nil,
            director: Bool? = nil,
            executive: Bool? = nil,
            legalGuardian: Bool? = nil,
            owner: Bool? = nil,
            percentOwnership: Stripe.Change<Double>? = nil,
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

extension StripeContracts9.Tokens.Request.Create.Person {
    @Form(keys: .snake)
    public struct UsCfpbData: Hashable, Sendable, Form.Coded {
        public var ethnicityDetails: StripeContracts9.Tokens.Request.Create.Person.UsCfpbData.EthnicityDetails?
        public var raceDetails: StripeContracts9.Tokens.Request.Create.Person.UsCfpbData.RaceDetails?
        public var selfIdentifiedGender: String?

        public init(
            ethnicityDetails: StripeContracts9.Tokens.Request.Create.Person.UsCfpbData.EthnicityDetails? = nil,
            raceDetails: StripeContracts9.Tokens.Request.Create.Person.UsCfpbData.RaceDetails? = nil,
            selfIdentifiedGender: String? = nil
        ) {
            self.ethnicityDetails = ethnicityDetails
            self.raceDetails = raceDetails
            self.selfIdentifiedGender = selfIdentifiedGender
        }
    }
}

extension StripeContracts9.Tokens.Request.Create.Person {
    @Form(keys: .snake)
    public struct Verification: Hashable, Sendable, Form.Coded {
        public var additionalDocument: StripeContracts9.Tokens.Request.Create.Person.Verification.AdditionalDocument?
        public var document: StripeContracts9.Tokens.Request.Create.Person.Verification.Document?

        public init(
            additionalDocument: StripeContracts9.Tokens.Request.Create.Person.Verification.AdditionalDocument? = nil,
            document: StripeContracts9.Tokens.Request.Create.Person.Verification.Document? = nil
        ) {
            self.additionalDocument = additionalDocument
            self.document = document
        }
    }
}

extension StripeContracts9.Tokens.Request.Create {
    @Form(keys: .snake)
    public struct Account: Hashable, Sendable, Form.Coded {
        public var businessType: StripeContracts9.Tokens.Request.Create.Account.BusinessType?
        public var company: StripeContracts9.Tokens.Request.Create.Account.Company?
        public var individual: StripeContracts9.Tokens.Request.Create.Account.Individual?
        public var tosShownAndAccepted: Bool?

        @inline(never)
        public init(
            businessType: StripeContracts9.Tokens.Request.Create.Account.BusinessType? = nil,
            company: StripeContracts9.Tokens.Request.Create.Account.Company? = nil,
            individual: StripeContracts9.Tokens.Request.Create.Account.Individual? = nil,
            tosShownAndAccepted: Bool? = nil
        ) {
            self.businessType = businessType
            self.company = company
            self.individual = individual
            self.tosShownAndAccepted = tosShownAndAccepted
        }
    }
}

extension StripeContracts9.Tokens.Request.Create {
    @Form(keys: .snake)
    public struct BankAccount: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var country: String
        public var accountHolderName: String?
        public var accountHolderType: StripeContracts9.Tokens.Request.Create.BankAccount.AccountHolderType?
        public var accountType: StripeContracts9.Tokens.Request.Create.BankAccount.AccountType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var paymentMethod: String?
        public var routingNumber: String?

        public init(
            accountNumber: String,
            country: String,
            accountHolderName: String? = nil,
            accountHolderType: StripeContracts9.Tokens.Request.Create.BankAccount.AccountHolderType? = nil,
            accountType: StripeContracts9.Tokens.Request.Create.BankAccount.AccountType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            paymentMethod: String? = nil,
            routingNumber: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.country = country
            self.accountHolderName = accountHolderName
            self.accountHolderType = accountHolderType
            self.accountType = accountType
            self.currency = currency
            self.paymentMethod = paymentMethod
            self.routingNumber = routingNumber
        }
    }
}

extension StripeContracts9.Tokens.Request.Create {
    public indirect enum Card: Hashable, Sendable, Form.Coded {
        case creditCardSpecs(StripeContracts9.Tokens.Request.Create.Card.CreditCardSpecs)
        case text(String)
    }
}

extension StripeContracts9.Tokens.Request.Create {
    @Form(keys: .snake)
    public struct CvcUpdate: Hashable, Sendable, Form.Coded {
        public var cvc: String

        public init(cvc: String) {
            self.cvc = cvc
        }
    }
}

extension StripeContracts9.Tokens.Request.Create {
    @Form(keys: .snake)
    public struct Person: Hashable, Sendable, Form.Coded {
        public var additionalTosAcceptances: StripeContracts9.Tokens.Request.Create.Person.AdditionalTosAcceptances?
        public var address: StripeContracts9.Tokens.Request.Create.Person.Address?
        public var addressKana: StripeContracts9.Tokens.Request.Create.Person.AddressKana?
        public var addressKanji: StripeContracts9.Tokens.Request.Create.Person.AddressKanji?
        public var dob: Stripe.Change<StripeContracts9.Tokens.Request.Create.Person.Dob>?
        public var documents: StripeContracts9.Tokens.Request.Create.Person.Documents?
        public var email: String?
        public var firstName: String?
        public var firstNameKana: String?
        public var firstNameKanji: String?
        public var fullNameAliases: Stripe.Change<[String]>?
        public var gender: String?
        public var idNumber: String?
        public var idNumberSecondary: String?
        public var lastName: String?
        public var lastNameKana: String?
        public var lastNameKanji: String?
        public var maidenName: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var nationality: String?
        public var phone: String?
        public var politicalExposure: StripeContracts9.Tokens.Request.Create.Person.PoliticalExposure?
        public var registeredAddress: StripeContracts9.Tokens.Request.Create.Person.RegisteredAddress?
        public var relationship: StripeContracts9.Tokens.Request.Create.Person.Relationship?
        @Named("ssn_last_4")
        public var ssnLast4: String?
        public var usCfpbData: StripeContracts9.Tokens.Request.Create.Person.UsCfpbData?
        public var verification: StripeContracts9.Tokens.Request.Create.Person.Verification?

        @inline(never)
        public init(
            additionalTosAcceptances: StripeContracts9.Tokens.Request.Create.Person.AdditionalTosAcceptances? = nil,
            address: StripeContracts9.Tokens.Request.Create.Person.Address? = nil,
            addressKana: StripeContracts9.Tokens.Request.Create.Person.AddressKana? = nil,
            addressKanji: StripeContracts9.Tokens.Request.Create.Person.AddressKanji? = nil,
            dob: Stripe.Change<StripeContracts9.Tokens.Request.Create.Person.Dob>? = nil,
            documents: StripeContracts9.Tokens.Request.Create.Person.Documents? = nil,
            email: String? = nil,
            firstName: String? = nil,
            firstNameKana: String? = nil,
            firstNameKanji: String? = nil,
            fullNameAliases: Stripe.Change<[String]>? = nil,
            gender: String? = nil,
            idNumber: String? = nil,
            idNumberSecondary: String? = nil,
            lastName: String? = nil,
            lastNameKana: String? = nil,
            lastNameKanji: String? = nil,
            maidenName: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            nationality: String? = nil,
            phone: String? = nil,
            politicalExposure: StripeContracts9.Tokens.Request.Create.Person.PoliticalExposure? = nil,
            registeredAddress: StripeContracts9.Tokens.Request.Create.Person.RegisteredAddress? = nil,
            relationship: StripeContracts9.Tokens.Request.Create.Person.Relationship? = nil,
            ssnLast4: String? = nil,
            usCfpbData: StripeContracts9.Tokens.Request.Create.Person.UsCfpbData? = nil,
            verification: StripeContracts9.Tokens.Request.Create.Person.Verification? = nil
        ) {
            self.additionalTosAcceptances = additionalTosAcceptances
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.dob = dob
            self.documents = documents
            self.email = email
            self.firstName = firstName
            self.firstNameKana = firstNameKana
            self.firstNameKanji = firstNameKanji
            self.fullNameAliases = fullNameAliases
            self.gender = gender
            self.idNumber = idNumber
            self.idNumberSecondary = idNumberSecondary
            self.lastName = lastName
            self.lastNameKana = lastNameKana
            self.lastNameKanji = lastNameKanji
            self.maidenName = maidenName
            self.metadata = metadata
            self.nationality = nationality
            self.phone = phone
            self.politicalExposure = politicalExposure
            self.registeredAddress = registeredAddress
            self.relationship = relationship
            self.ssnLast4 = ssnLast4
            self.usCfpbData = usCfpbData
            self.verification = verification
        }
    }
}

extension StripeContracts9.Tokens.Request.Create {
    @Form(keys: .snake)
    public struct Pii: Hashable, Sendable, Form.Coded {
        public var idNumber: String?

        public init(idNumber: String? = nil) {
            self.idNumber = idNumber
        }
    }
}
