public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoDocumentReport: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.GelatoDocumentReport.Status
        public var address: Stripe.Address?
        public var dob: Stripe.GelatoDataDocumentReportDateOfBirth?
        public var error: Stripe.GelatoDocumentReportError?
        public var expirationDate: Stripe.GelatoDataDocumentReportExpirationDate?
        public var files: [String]?
        public var firstName: String?
        public var issuedDate: Stripe.GelatoDataDocumentReportIssuedDate?
        public var issuingCountry: String?
        public var lastName: String?
        public var number: String?
        public var sex: Stripe.GelatoDocumentReport.Sex?
        public var type: Stripe.GelatoDocumentReport.TypeValue?
        public var unparsedPlaceOfBirth: String?
        public var unparsedSex: String?

        public init(
            status: Stripe.GelatoDocumentReport.Status,
            address: Stripe.Address? = nil,
            dob: Stripe.GelatoDataDocumentReportDateOfBirth? = nil,
            error: Stripe.GelatoDocumentReportError? = nil,
            expirationDate: Stripe.GelatoDataDocumentReportExpirationDate? = nil,
            files: [String]? = nil,
            firstName: String? = nil,
            issuedDate: Stripe.GelatoDataDocumentReportIssuedDate? = nil,
            issuingCountry: String? = nil,
            lastName: String? = nil,
            number: String? = nil,
            sex: Stripe.GelatoDocumentReport.Sex? = nil,
            type: Stripe.GelatoDocumentReport.TypeValue? = nil,
            unparsedPlaceOfBirth: String? = nil,
            unparsedSex: String? = nil
        ) {
            self.status = status
            self.address = address
            self.dob = dob
            self.error = error
            self.expirationDate = expirationDate
            self.files = files
            self.firstName = firstName
            self.issuedDate = issuedDate
            self.issuingCountry = issuingCountry
            self.lastName = lastName
            self.number = number
            self.sex = sex
            self.type = type
            self.unparsedPlaceOfBirth = unparsedPlaceOfBirth
            self.unparsedSex = unparsedSex
        }
    }
}

extension Stripe.GelatoDocumentReport.Sex {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "[redacted]": .redacted
            case "female": .female
            case "male": .male
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redacted: "[redacted]"
        case .female: "female"
        case .male: "male"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoDocumentReport.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoDocumentReport.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "driving_license": .drivingLicense
            case "id_card": .idCard
            case "passport": .passport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drivingLicense: "driving_license"
        case .idCard: "id_card"
        case .passport: "passport"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoDocumentReport {
    public enum Sex: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redacted
        case female
        case male
        case unknown
        case other(String)
    }
}

extension Stripe.GelatoDocumentReport {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}

extension Stripe.GelatoDocumentReport {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drivingLicense
        case idCard
        case passport
        case other(String)
    }
}
