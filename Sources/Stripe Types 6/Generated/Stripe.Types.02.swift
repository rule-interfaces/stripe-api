import Coder_Macros
public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Person: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var created: Int64
        public var id: String
        public let object: Stripe.Person.Object
        public var additionalTosAcceptances: Stripe.PersonAdditionalTosAcceptances?
        public var address: Stripe.Address?
        public var addressKana: Stripe.LegalEntityJapanAddress?
        public var addressKanji: Stripe.LegalEntityJapanAddress?
        public var dob: Stripe.LegalEntityDob?
        public var email: String?
        public var firstName: String?
        public var firstNameKana: String?
        public var firstNameKanji: String?
        public var fullNameAliases: [String]?
        public var futureRequirements: Stripe.PersonFutureRequirements?
        public var gender: String?
        public var idNumberProvided: Bool?
        public var idNumberSecondaryProvided: Bool?
        public var lastName: String?
        public var lastNameKana: String?
        public var lastNameKanji: String?
        public var maidenName: String?
        public var metadata: [String: String]?
        public var nationality: String?
        public var phone: String?
        public var politicalExposure: Stripe.Person.PoliticalExposure?
        public var registeredAddress: Stripe.Address?
        public var relationship: Stripe.PersonRelationship?
        public var requirements: Stripe.PersonRequirements?
        @Named("ssn_last_4_provided")
        public var ssnLast4Provided: Bool?
        public var usCfpbData: Stripe.PersonUsCfpbData?
        public var verification: Stripe.LegalEntityPersonVerification?

        @inline(never)
        public init(
            account: String,
            created: Int64,
            id: String,
            additionalTosAcceptances: Stripe.PersonAdditionalTosAcceptances? = nil,
            address: Stripe.Address? = nil,
            addressKana: Stripe.LegalEntityJapanAddress? = nil,
            addressKanji: Stripe.LegalEntityJapanAddress? = nil,
            dob: Stripe.LegalEntityDob? = nil,
            email: String? = nil,
            firstName: String? = nil,
            firstNameKana: String? = nil,
            firstNameKanji: String? = nil,
            fullNameAliases: [String]? = nil,
            futureRequirements: Stripe.PersonFutureRequirements? = nil,
            gender: String? = nil,
            idNumberProvided: Bool? = nil,
            idNumberSecondaryProvided: Bool? = nil,
            lastName: String? = nil,
            lastNameKana: String? = nil,
            lastNameKanji: String? = nil,
            maidenName: String? = nil,
            metadata: [String: String]? = nil,
            nationality: String? = nil,
            phone: String? = nil,
            politicalExposure: Stripe.Person.PoliticalExposure? = nil,
            registeredAddress: Stripe.Address? = nil,
            relationship: Stripe.PersonRelationship? = nil,
            requirements: Stripe.PersonRequirements? = nil,
            ssnLast4Provided: Bool? = nil,
            usCfpbData: Stripe.PersonUsCfpbData? = nil,
            verification: Stripe.LegalEntityPersonVerification? = nil
        ) {
            self.account = account
            self.created = created
            self.id = id
            self.additionalTosAcceptances = additionalTosAcceptances
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.dob = dob
            self.email = email
            self.firstName = firstName
            self.firstNameKana = firstNameKana
            self.firstNameKanji = firstNameKanji
            self.fullNameAliases = fullNameAliases
            self.futureRequirements = futureRequirements
            self.gender = gender
            self.idNumberProvided = idNumberProvided
            self.idNumberSecondaryProvided = idNumberSecondaryProvided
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
            self.requirements = requirements
            self.ssnLast4Provided = ssnLast4Provided
            self.usCfpbData = usCfpbData
            self.verification = verification
            self.object = .person
        }

        private init(
            account: String,
            created: Int64,
            id: String,
            object: Stripe.Person.Object,
            additionalTosAcceptances: Stripe.PersonAdditionalTosAcceptances?,
            address: Stripe.Address?,
            addressKana: Stripe.LegalEntityJapanAddress?,
            addressKanji: Stripe.LegalEntityJapanAddress?,
            dob: Stripe.LegalEntityDob?,
            email: String?,
            firstName: String?,
            firstNameKana: String?,
            firstNameKanji: String?,
            fullNameAliases: [String]?,
            futureRequirements: Stripe.PersonFutureRequirements?,
            gender: String?,
            idNumberProvided: Bool?,
            idNumberSecondaryProvided: Bool?,
            lastName: String?,
            lastNameKana: String?,
            lastNameKanji: String?,
            maidenName: String?,
            metadata: [String: String]?,
            nationality: String?,
            phone: String?,
            politicalExposure: Stripe.Person.PoliticalExposure?,
            registeredAddress: Stripe.Address?,
            relationship: Stripe.PersonRelationship?,
            requirements: Stripe.PersonRequirements?,
            ssnLast4Provided: Bool?,
            usCfpbData: Stripe.PersonUsCfpbData?,
            verification: Stripe.LegalEntityPersonVerification?
        ) {
            self.account = account
            self.created = created
            self.id = id
            self.object = object
            self.additionalTosAcceptances = additionalTosAcceptances
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.dob = dob
            self.email = email
            self.firstName = firstName
            self.firstNameKana = firstNameKana
            self.firstNameKanji = firstNameKanji
            self.fullNameAliases = fullNameAliases
            self.futureRequirements = futureRequirements
            self.gender = gender
            self.idNumberProvided = idNumberProvided
            self.idNumberSecondaryProvided = idNumberSecondaryProvided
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
            self.requirements = requirements
            self.ssnLast4Provided = ssnLast4Provided
            self.usCfpbData = usCfpbData
            self.verification = verification
        }
    }
}

extension Stripe.Person.Object {
    public var description: String { rawValue }
}

extension Stripe.Person.PoliticalExposure {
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

extension Stripe.Person {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case person
    }
}

extension Stripe.Person {
    public enum PoliticalExposure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case existing
        case none
        case other(String)
    }
}
