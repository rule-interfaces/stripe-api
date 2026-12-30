public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonEthnicityDetails: Hashable, Sendable, JSON.Coded {
        public var ethnicity: [Stripe.PersonEthnicityDetails.Ethnicity]?
        public var ethnicityOther: String?

        public init(ethnicity: [Stripe.PersonEthnicityDetails.Ethnicity]? = nil, ethnicityOther: String? = nil) {
            self.ethnicity = ethnicity
            self.ethnicityOther = ethnicityOther
        }
    }
}

extension Stripe.PersonEthnicityDetails.Ethnicity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cuban": .cuban
            case "hispanic_or_latino": .hispanicOrLatino
            case "mexican": .mexican
            case "not_hispanic_or_latino": .notHispanicOrLatino
            case "other_hispanic_or_latino": .otherHispanicOrLatino
            case "prefer_not_to_answer": .preferNotToAnswer
            case "puerto_rican": .puertoRican
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cuban: "cuban"
        case .hispanicOrLatino: "hispanic_or_latino"
        case .mexican: "mexican"
        case .notHispanicOrLatino: "not_hispanic_or_latino"
        case .otherHispanicOrLatino: "other_hispanic_or_latino"
        case .preferNotToAnswer: "prefer_not_to_answer"
        case .puertoRican: "puerto_rican"
        case .other(let value): value
        }
    }
}

extension Stripe.PersonEthnicityDetails {
    public enum Ethnicity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cuban
        case hispanicOrLatino
        case mexican
        case notHispanicOrLatino
        case otherHispanicOrLatino
        case preferNotToAnswer
        case puertoRican
        case other(String)
    }
}
