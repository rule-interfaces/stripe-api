public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoVerifiedOutputs: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address?
        public var dob: Stripe.GelatoDataVerifiedOutputsDate?
        public var email: String?
        public var firstName: String?
        public var idNumber: String?
        public var idNumberType: Stripe.GelatoVerifiedOutputs.IdNumberType?
        public var lastName: String?
        public var phone: String?
        public var sex: Stripe.GelatoVerifiedOutputs.Sex?
        public var unparsedPlaceOfBirth: String?
        public var unparsedSex: String?

        public init(
            address: Stripe.Address? = nil,
            dob: Stripe.GelatoDataVerifiedOutputsDate? = nil,
            email: String? = nil,
            firstName: String? = nil,
            idNumber: String? = nil,
            idNumberType: Stripe.GelatoVerifiedOutputs.IdNumberType? = nil,
            lastName: String? = nil,
            phone: String? = nil,
            sex: Stripe.GelatoVerifiedOutputs.Sex? = nil,
            unparsedPlaceOfBirth: String? = nil,
            unparsedSex: String? = nil
        ) {
            self.address = address
            self.dob = dob
            self.email = email
            self.firstName = firstName
            self.idNumber = idNumber
            self.idNumberType = idNumberType
            self.lastName = lastName
            self.phone = phone
            self.sex = sex
            self.unparsedPlaceOfBirth = unparsedPlaceOfBirth
            self.unparsedSex = unparsedSex
        }
    }
}

extension Stripe.GelatoVerifiedOutputs.IdNumberType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "br_cpf": .brCpf
            case "sg_nric": .sgNric
            case "us_ssn": .usSsn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .brCpf: "br_cpf"
        case .sgNric: "sg_nric"
        case .usSsn: "us_ssn"
        case .other(let value): value
        }
    }
}

extension Stripe.GelatoVerifiedOutputs.Sex {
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

extension Stripe.GelatoVerifiedOutputs {
    public enum IdNumberType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case brCpf
        case sgNric
        case usSsn
        case other(String)
    }
}

extension Stripe.GelatoVerifiedOutputs {
    public enum Sex: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redacted
        case female
        case male
        case unknown
        case other(String)
    }
}
