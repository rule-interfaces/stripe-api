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
public import Stripe_Types_6

extension StripeContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Persons: Persons.Interface, Sendable {
        public protocol Interface {
            func list(account: String, _ query: StripeContracts2.Accounts.Persons.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.Accounts.Persons.Reply.List
            func create(
                account: String,
                _ headers: StripeContracts2.Accounts.Persons.Request.CreateHeaders,
                _ request: StripeContracts2.Accounts.Persons.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.Person
            func get(account: String, person: String, _ query: StripeContracts2.Accounts.Persons.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Person
            func update(
                account: String,
                person: String,
                _ headers: StripeContracts2.Accounts.Persons.Request.UpdateHeaders,
                _ request: StripeContracts2.Accounts.Persons.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.Person
            func delete(account: String, person: String) async throws(Stripe.Failure) -> Stripe.DeletedPerson
        }
    }
}

extension StripeContracts2.Accounts.Persons: HTTP.Interface {}

extension StripeContracts2.Accounts.Persons.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/accounts"
        \.account
        "persons"
        HTTP.Query.form(StripeContracts2.Accounts.Persons.Request.ListQuery.self)
    }
}

extension StripeContracts2.Accounts.Persons.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/accounts"
        \.account
        "persons"
        HTTP.Header.record(StripeContracts2.Accounts.Persons.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.Accounts.Persons.Request.Create.self)
    }
}

extension StripeContracts2.Accounts.Persons.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/accounts"
        \.account
        "persons"
        \.person
        HTTP.Query.form(StripeContracts2.Accounts.Persons.Request.GetQuery.self)
    }
}

extension StripeContracts2.Accounts.Persons.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/accounts"
        \.account
        "persons"
        \.person
        HTTP.Header.record(StripeContracts2.Accounts.Persons.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts2.Accounts.Persons.Request.Update.self)
    }
}

extension StripeContracts2.Accounts.Persons.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/accounts"
        \.account
        "persons"
        \.person
    }
}

extension StripeContracts2.Accounts.Persons {
    public enum Request {}
}

extension StripeContracts2.Accounts.Persons.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var relationship: StripeContracts2.Accounts.Persons.Request.ListQuery.Relationship?
        public var startingAfter: String?

        public init(
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            relationship: StripeContracts2.Accounts.Persons.Request.ListQuery.Relationship? = nil,
            startingAfter: String? = nil
        ) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.relationship = relationship
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var additionalTosAcceptances: StripeContracts2.Accounts.Persons.Request.Create.AdditionalTosAcceptances?
        public var address: StripeContracts2.Accounts.Persons.Request.Create.Address?
        public var addressKana: StripeContracts2.Accounts.Persons.Request.Create.AddressKana?
        public var addressKanji: StripeContracts2.Accounts.Persons.Request.Create.AddressKanji?
        public var dob: Stripe.Change<StripeContracts2.Accounts.Persons.Request.Create.Dob>?
        public var documents: StripeContracts2.Accounts.Persons.Request.Create.Documents?
        public var email: String?
        public var expand: [String]?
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
        public var personToken: String?
        public var phone: String?
        public var politicalExposure: StripeContracts2.Accounts.Persons.Request.Create.PoliticalExposure?
        public var registeredAddress: StripeContracts2.Accounts.Persons.Request.Create.RegisteredAddress?
        public var relationship: StripeContracts2.Accounts.Persons.Request.Create.Relationship?
        @Named("ssn_last_4")
        public var ssnLast4: String?
        public var usCfpbData: StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData?
        public var verification: StripeContracts2.Accounts.Persons.Request.Create.Verification?

        @inline(never)
        public init(
            additionalTosAcceptances: StripeContracts2.Accounts.Persons.Request.Create.AdditionalTosAcceptances? = nil,
            address: StripeContracts2.Accounts.Persons.Request.Create.Address? = nil,
            addressKana: StripeContracts2.Accounts.Persons.Request.Create.AddressKana? = nil,
            addressKanji: StripeContracts2.Accounts.Persons.Request.Create.AddressKanji? = nil,
            dob: Stripe.Change<StripeContracts2.Accounts.Persons.Request.Create.Dob>? = nil,
            documents: StripeContracts2.Accounts.Persons.Request.Create.Documents? = nil,
            email: String? = nil,
            expand: [String]? = nil,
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
            personToken: String? = nil,
            phone: String? = nil,
            politicalExposure: StripeContracts2.Accounts.Persons.Request.Create.PoliticalExposure? = nil,
            registeredAddress: StripeContracts2.Accounts.Persons.Request.Create.RegisteredAddress? = nil,
            relationship: StripeContracts2.Accounts.Persons.Request.Create.Relationship? = nil,
            ssnLast4: String? = nil,
            usCfpbData: StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData? = nil,
            verification: StripeContracts2.Accounts.Persons.Request.Create.Verification? = nil
        ) {
            self.additionalTosAcceptances = additionalTosAcceptances
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.dob = dob
            self.documents = documents
            self.email = email
            self.expand = expand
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
            self.personToken = personToken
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

extension StripeContracts2.Accounts.Persons.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var additionalTosAcceptances: StripeContracts2.Accounts.Persons.Request.Update.AdditionalTosAcceptances?
        public var address: StripeContracts2.Accounts.Persons.Request.Update.Address?
        public var addressKana: StripeContracts2.Accounts.Persons.Request.Update.AddressKana?
        public var addressKanji: StripeContracts2.Accounts.Persons.Request.Update.AddressKanji?
        public var dob: Stripe.Change<StripeContracts2.Accounts.Persons.Request.Update.Dob>?
        public var documents: StripeContracts2.Accounts.Persons.Request.Update.Documents?
        public var email: String?
        public var expand: [String]?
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
        public var personToken: String?
        public var phone: String?
        public var politicalExposure: StripeContracts2.Accounts.Persons.Request.Update.PoliticalExposure?
        public var registeredAddress: StripeContracts2.Accounts.Persons.Request.Update.RegisteredAddress?
        public var relationship: StripeContracts2.Accounts.Persons.Request.Update.Relationship?
        @Named("ssn_last_4")
        public var ssnLast4: String?
        public var usCfpbData: StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData?
        public var verification: StripeContracts2.Accounts.Persons.Request.Update.Verification?

        @inline(never)
        public init(
            additionalTosAcceptances: StripeContracts2.Accounts.Persons.Request.Update.AdditionalTosAcceptances? = nil,
            address: StripeContracts2.Accounts.Persons.Request.Update.Address? = nil,
            addressKana: StripeContracts2.Accounts.Persons.Request.Update.AddressKana? = nil,
            addressKanji: StripeContracts2.Accounts.Persons.Request.Update.AddressKanji? = nil,
            dob: Stripe.Change<StripeContracts2.Accounts.Persons.Request.Update.Dob>? = nil,
            documents: StripeContracts2.Accounts.Persons.Request.Update.Documents? = nil,
            email: String? = nil,
            expand: [String]? = nil,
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
            personToken: String? = nil,
            phone: String? = nil,
            politicalExposure: StripeContracts2.Accounts.Persons.Request.Update.PoliticalExposure? = nil,
            registeredAddress: StripeContracts2.Accounts.Persons.Request.Update.RegisteredAddress? = nil,
            relationship: StripeContracts2.Accounts.Persons.Request.Update.Relationship? = nil,
            ssnLast4: String? = nil,
            usCfpbData: StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData? = nil,
            verification: StripeContracts2.Accounts.Persons.Request.Update.Verification? = nil
        ) {
            self.additionalTosAcceptances = additionalTosAcceptances
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.dob = dob
            self.documents = documents
            self.email = email
            self.expand = expand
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
            self.personToken = personToken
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

extension StripeContracts2.Accounts.Persons {
    public enum Reply {}
}

extension StripeContracts2.Accounts.Persons.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Person]
        public var hasMore: Bool
        public let object: StripeContracts2.Accounts.Persons.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Person], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Person], hasMore: Bool, object: StripeContracts2.Accounts.Persons.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.ListQuery {
    @Form(keys: .snake)
    public struct Relationship: Hashable, Sendable, Form.Coded {
        public var authorizer: Bool?
        public var director: Bool?
        public var executive: Bool?
        public var legalGuardian: Bool?
        public var owner: Bool?
        public var representative: Bool?

        public init(authorizer: Bool? = nil, director: Bool? = nil, executive: Bool? = nil, legalGuardian: Bool? = nil, owner: Bool? = nil, representative: Bool? = nil) {
            self.authorizer = authorizer
            self.director = director
            self.executive = executive
            self.legalGuardian = legalGuardian
            self.owner = owner
            self.representative = representative
        }
    }
}

extension StripeContracts2.Accounts.Persons.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Persons.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts2.Accounts.Persons.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Accounts.Persons.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Create.AdditionalTosAcceptances {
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

extension StripeContracts2.Accounts.Persons.Request.Create.Documents {
    @Form(keys: .snake)
    public struct CompanyAuthorization: Hashable, Sendable, Form.Coded {
        public var files: [Stripe.Change<String>]?

        public init(files: [Stripe.Change<String>]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Create.Documents {
    @Form(keys: .snake)
    public struct Passport: Hashable, Sendable, Form.Coded {
        public var files: [Stripe.Change<String>]?

        public init(files: [Stripe.Change<String>]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Create.Documents {
    @Form(keys: .snake)
    public struct Visa: Hashable, Sendable, Form.Coded {
        public var files: [Stripe.Change<String>]?

        public init(files: [Stripe.Change<String>]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Create.PoliticalExposure {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData.EthnicityDetails.Ethnicity {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData.EthnicityDetails {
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

extension StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData.RaceDetails.Race {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData.RaceDetails {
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

extension StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData {
    @Form(keys: .snake)
    public struct EthnicityDetails: Hashable, Sendable, Form.Coded {
        public var ethnicity: [StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData.EthnicityDetails.Ethnicity]?
        public var ethnicityOther: String?

        public init(ethnicity: [StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData.EthnicityDetails.Ethnicity]? = nil, ethnicityOther: String? = nil) {
            self.ethnicity = ethnicity
            self.ethnicityOther = ethnicityOther
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData {
    @Form(keys: .snake)
    public struct RaceDetails: Hashable, Sendable, Form.Coded {
        public var race: [StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData.RaceDetails.Race]?
        public var raceOther: String?

        public init(race: [StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData.RaceDetails.Race]? = nil, raceOther: String? = nil) {
            self.race = race
            self.raceOther = raceOther
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Create.Verification {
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

extension StripeContracts2.Accounts.Persons.Request.Create.Verification {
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

extension StripeContracts2.Accounts.Persons.Request.Create {
    @Form(keys: .snake)
    public struct AdditionalTosAcceptances: Hashable, Sendable, Form.Coded {
        public var account: StripeContracts2.Accounts.Persons.Request.Create.AdditionalTosAcceptances.Account?

        public init(account: StripeContracts2.Accounts.Persons.Request.Create.AdditionalTosAcceptances.Account? = nil) {
            self.account = account
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Create {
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

extension StripeContracts2.Accounts.Persons.Request.Create {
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

extension StripeContracts2.Accounts.Persons.Request.Create {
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

extension StripeContracts2.Accounts.Persons.Request.Create {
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

extension StripeContracts2.Accounts.Persons.Request.Create {
    @Form(keys: .snake)
    public struct Documents: Hashable, Sendable, Form.Coded {
        public var companyAuthorization: StripeContracts2.Accounts.Persons.Request.Create.Documents.CompanyAuthorization?
        public var passport: StripeContracts2.Accounts.Persons.Request.Create.Documents.Passport?
        public var visa: StripeContracts2.Accounts.Persons.Request.Create.Documents.Visa?

        public init(
            companyAuthorization: StripeContracts2.Accounts.Persons.Request.Create.Documents.CompanyAuthorization? = nil,
            passport: StripeContracts2.Accounts.Persons.Request.Create.Documents.Passport? = nil,
            visa: StripeContracts2.Accounts.Persons.Request.Create.Documents.Visa? = nil
        ) {
            self.companyAuthorization = companyAuthorization
            self.passport = passport
            self.visa = visa
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Create {
    public enum PoliticalExposure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case existing
        case none
    }
}

extension StripeContracts2.Accounts.Persons.Request.Create {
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

extension StripeContracts2.Accounts.Persons.Request.Create {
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

extension StripeContracts2.Accounts.Persons.Request.Create {
    @Form(keys: .snake)
    public struct UsCfpbData: Hashable, Sendable, Form.Coded {
        public var ethnicityDetails: StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData.EthnicityDetails?
        public var raceDetails: StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData.RaceDetails?
        public var selfIdentifiedGender: String?

        public init(
            ethnicityDetails: StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData.EthnicityDetails? = nil,
            raceDetails: StripeContracts2.Accounts.Persons.Request.Create.UsCfpbData.RaceDetails? = nil,
            selfIdentifiedGender: String? = nil
        ) {
            self.ethnicityDetails = ethnicityDetails
            self.raceDetails = raceDetails
            self.selfIdentifiedGender = selfIdentifiedGender
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Create {
    @Form(keys: .snake)
    public struct Verification: Hashable, Sendable, Form.Coded {
        public var additionalDocument: StripeContracts2.Accounts.Persons.Request.Create.Verification.AdditionalDocument?
        public var document: StripeContracts2.Accounts.Persons.Request.Create.Verification.Document?

        public init(
            additionalDocument: StripeContracts2.Accounts.Persons.Request.Create.Verification.AdditionalDocument? = nil,
            document: StripeContracts2.Accounts.Persons.Request.Create.Verification.Document? = nil
        ) {
            self.additionalDocument = additionalDocument
            self.document = document
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Accounts.Persons.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Update.AdditionalTosAcceptances {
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

extension StripeContracts2.Accounts.Persons.Request.Update.Documents {
    @Form(keys: .snake)
    public struct CompanyAuthorization: Hashable, Sendable, Form.Coded {
        public var files: [Stripe.Change<String>]?

        public init(files: [Stripe.Change<String>]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Update.Documents {
    @Form(keys: .snake)
    public struct Passport: Hashable, Sendable, Form.Coded {
        public var files: [Stripe.Change<String>]?

        public init(files: [Stripe.Change<String>]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Update.Documents {
    @Form(keys: .snake)
    public struct Visa: Hashable, Sendable, Form.Coded {
        public var files: [Stripe.Change<String>]?

        public init(files: [Stripe.Change<String>]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Update.PoliticalExposure {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData.EthnicityDetails.Ethnicity {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData.EthnicityDetails {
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

extension StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData.RaceDetails.Race {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData.RaceDetails {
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

extension StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData {
    @Form(keys: .snake)
    public struct EthnicityDetails: Hashable, Sendable, Form.Coded {
        public var ethnicity: [StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData.EthnicityDetails.Ethnicity]?
        public var ethnicityOther: String?

        public init(ethnicity: [StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData.EthnicityDetails.Ethnicity]? = nil, ethnicityOther: String? = nil) {
            self.ethnicity = ethnicity
            self.ethnicityOther = ethnicityOther
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData {
    @Form(keys: .snake)
    public struct RaceDetails: Hashable, Sendable, Form.Coded {
        public var race: [StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData.RaceDetails.Race]?
        public var raceOther: String?

        public init(race: [StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData.RaceDetails.Race]? = nil, raceOther: String? = nil) {
            self.race = race
            self.raceOther = raceOther
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Update.Verification {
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

extension StripeContracts2.Accounts.Persons.Request.Update.Verification {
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

extension StripeContracts2.Accounts.Persons.Request.Update {
    @Form(keys: .snake)
    public struct AdditionalTosAcceptances: Hashable, Sendable, Form.Coded {
        public var account: StripeContracts2.Accounts.Persons.Request.Update.AdditionalTosAcceptances.Account?

        public init(account: StripeContracts2.Accounts.Persons.Request.Update.AdditionalTosAcceptances.Account? = nil) {
            self.account = account
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Update {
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

extension StripeContracts2.Accounts.Persons.Request.Update {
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

extension StripeContracts2.Accounts.Persons.Request.Update {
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

extension StripeContracts2.Accounts.Persons.Request.Update {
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

extension StripeContracts2.Accounts.Persons.Request.Update {
    @Form(keys: .snake)
    public struct Documents: Hashable, Sendable, Form.Coded {
        public var companyAuthorization: StripeContracts2.Accounts.Persons.Request.Update.Documents.CompanyAuthorization?
        public var passport: StripeContracts2.Accounts.Persons.Request.Update.Documents.Passport?
        public var visa: StripeContracts2.Accounts.Persons.Request.Update.Documents.Visa?

        public init(
            companyAuthorization: StripeContracts2.Accounts.Persons.Request.Update.Documents.CompanyAuthorization? = nil,
            passport: StripeContracts2.Accounts.Persons.Request.Update.Documents.Passport? = nil,
            visa: StripeContracts2.Accounts.Persons.Request.Update.Documents.Visa? = nil
        ) {
            self.companyAuthorization = companyAuthorization
            self.passport = passport
            self.visa = visa
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Update {
    public enum PoliticalExposure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case existing
        case none
    }
}

extension StripeContracts2.Accounts.Persons.Request.Update {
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

extension StripeContracts2.Accounts.Persons.Request.Update {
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

extension StripeContracts2.Accounts.Persons.Request.Update {
    @Form(keys: .snake)
    public struct UsCfpbData: Hashable, Sendable, Form.Coded {
        public var ethnicityDetails: StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData.EthnicityDetails?
        public var raceDetails: StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData.RaceDetails?
        public var selfIdentifiedGender: String?

        public init(
            ethnicityDetails: StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData.EthnicityDetails? = nil,
            raceDetails: StripeContracts2.Accounts.Persons.Request.Update.UsCfpbData.RaceDetails? = nil,
            selfIdentifiedGender: String? = nil
        ) {
            self.ethnicityDetails = ethnicityDetails
            self.raceDetails = raceDetails
            self.selfIdentifiedGender = selfIdentifiedGender
        }
    }
}

extension StripeContracts2.Accounts.Persons.Request.Update {
    @Form(keys: .snake)
    public struct Verification: Hashable, Sendable, Form.Coded {
        public var additionalDocument: StripeContracts2.Accounts.Persons.Request.Update.Verification.AdditionalDocument?
        public var document: StripeContracts2.Accounts.Persons.Request.Update.Verification.Document?

        public init(
            additionalDocument: StripeContracts2.Accounts.Persons.Request.Update.Verification.AdditionalDocument? = nil,
            document: StripeContracts2.Accounts.Persons.Request.Update.Verification.Document? = nil
        ) {
            self.additionalDocument = additionalDocument
            self.document = document
        }
    }
}
