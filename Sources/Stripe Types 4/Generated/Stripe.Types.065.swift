public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoIdNumberReport: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.GelatoIdNumberReport.Status
        public var dob: Stripe.GelatoDataIdNumberReportDate?
        public var error: Stripe.GelatoIdNumberReportError?
        public var firstName: String?
        public var idNumber: String?
        public var idNumberType: Stripe.GelatoIdNumberReport.IdNumberType?
        public var lastName: String?

        public init(
            status: Stripe.GelatoIdNumberReport.Status,
            dob: Stripe.GelatoDataIdNumberReportDate? = nil,
            error: Stripe.GelatoIdNumberReportError? = nil,
            firstName: String? = nil,
            idNumber: String? = nil,
            idNumberType: Stripe.GelatoIdNumberReport.IdNumberType? = nil,
            lastName: String? = nil
        ) {
            self.status = status
            self.dob = dob
            self.error = error
            self.firstName = firstName
            self.idNumber = idNumber
            self.idNumberType = idNumberType
            self.lastName = lastName
        }
    }
}

extension Stripe.GelatoIdNumberReport.IdNumberType {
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

extension Stripe.GelatoIdNumberReport.Status {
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

extension Stripe.GelatoIdNumberReport {
    public enum IdNumberType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case brCpf
        case sgNric
        case usSsn
        case other(String)
    }
}

extension Stripe.GelatoIdNumberReport {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}
