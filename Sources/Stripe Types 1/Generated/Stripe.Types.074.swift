public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardholderRequirements: Hashable, Sendable, JSON.Coded {
        public var disabledReason: Stripe.IssuingCardholderRequirements.DisabledReason?
        public var pastDue: [Stripe.IssuingCardholderRequirements.PastDue]?

        public init(disabledReason: Stripe.IssuingCardholderRequirements.DisabledReason? = nil, pastDue: [Stripe.IssuingCardholderRequirements.PastDue]? = nil) {
            self.disabledReason = disabledReason
            self.pastDue = pastDue
        }
    }
}

extension Stripe.IssuingCardholderRequirements.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "listed": .listed
            case "rejected.listed": .rejectedListed
            case "requirements.past_due": .requirementsPastDue
            case "under_review": .underReview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .listed: "listed"
        case .rejectedListed: "rejected.listed"
        case .requirementsPastDue: "requirements.past_due"
        case .underReview: "under_review"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardholderRequirements.PastDue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "company.tax_id": .companyTaxId
            case "individual.card_issuing.user_terms_acceptance.date": .individualCardIssuingUserTermsAcceptanceDate
            case "individual.card_issuing.user_terms_acceptance.ip": .individualCardIssuingUserTermsAcceptanceIp
            case "individual.dob.day": .individualDobDay
            case "individual.dob.month": .individualDobMonth
            case "individual.dob.year": .individualDobYear
            case "individual.first_name": .individualFirstName
            case "individual.last_name": .individualLastName
            case "individual.verification.document": .individualVerificationDocument
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .companyTaxId: "company.tax_id"
        case .individualCardIssuingUserTermsAcceptanceDate: "individual.card_issuing.user_terms_acceptance.date"
        case .individualCardIssuingUserTermsAcceptanceIp: "individual.card_issuing.user_terms_acceptance.ip"
        case .individualDobDay: "individual.dob.day"
        case .individualDobMonth: "individual.dob.month"
        case .individualDobYear: "individual.dob.year"
        case .individualFirstName: "individual.first_name"
        case .individualLastName: "individual.last_name"
        case .individualVerificationDocument: "individual.verification.document"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingCardholderRequirements {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listed
        case rejectedListed
        case requirementsPastDue
        case underReview
        case other(String)
    }
}

extension Stripe.IssuingCardholderRequirements {
    public enum PastDue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case companyTaxId
        case individualCardIssuingUserTermsAcceptanceDate
        case individualCardIssuingUserTermsAcceptanceIp
        case individualDobDay
        case individualDobMonth
        case individualDobYear
        case individualFirstName
        case individualLastName
        case individualVerificationDocument
        case other(String)
    }
}
