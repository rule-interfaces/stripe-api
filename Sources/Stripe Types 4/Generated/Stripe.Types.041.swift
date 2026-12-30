public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBusinessProfile: Hashable, Sendable, JSON.Coded {
        public var annualRevenue: Stripe.AccountAnnualRevenue?
        public var estimatedWorkerCount: Int64?
        public var mcc: String?
        public var minorityOwnedBusinessDesignation: [Stripe.AccountBusinessProfile.MinorityOwnedBusinessDesignation]?
        public var monthlyEstimatedRevenue: Stripe.AccountMonthlyEstimatedRevenue?
        public var name: String?
        public var productDescription: String?
        public var specifiedCommercialTransactionsActUrl: String?
        public var supportAddress: Stripe.Address?
        public var supportEmail: String?
        public var supportPhone: String?
        public var supportUrl: String?
        public var url: String?

        public init(
            annualRevenue: Stripe.AccountAnnualRevenue? = nil,
            estimatedWorkerCount: Int64? = nil,
            mcc: String? = nil,
            minorityOwnedBusinessDesignation: [Stripe.AccountBusinessProfile.MinorityOwnedBusinessDesignation]? = nil,
            monthlyEstimatedRevenue: Stripe.AccountMonthlyEstimatedRevenue? = nil,
            name: String? = nil,
            productDescription: String? = nil,
            specifiedCommercialTransactionsActUrl: String? = nil,
            supportAddress: Stripe.Address? = nil,
            supportEmail: String? = nil,
            supportPhone: String? = nil,
            supportUrl: String? = nil,
            url: String? = nil
        ) {
            self.annualRevenue = annualRevenue
            self.estimatedWorkerCount = estimatedWorkerCount
            self.mcc = mcc
            self.minorityOwnedBusinessDesignation = minorityOwnedBusinessDesignation
            self.monthlyEstimatedRevenue = monthlyEstimatedRevenue
            self.name = name
            self.productDescription = productDescription
            self.specifiedCommercialTransactionsActUrl = specifiedCommercialTransactionsActUrl
            self.supportAddress = supportAddress
            self.supportEmail = supportEmail
            self.supportPhone = supportPhone
            self.supportUrl = supportUrl
            self.url = url
        }
    }
}

extension Stripe.AccountBusinessProfile.MinorityOwnedBusinessDesignation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lgbtqi_owned_business": .lgbtqiOwnedBusiness
            case "minority_owned_business": .minorityOwnedBusiness
            case "none_of_these_apply": .noneOfTheseApply
            case "prefer_not_to_answer": .preferNotToAnswer
            case "women_owned_business": .womenOwnedBusiness
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lgbtqiOwnedBusiness: "lgbtqi_owned_business"
        case .minorityOwnedBusiness: "minority_owned_business"
        case .noneOfTheseApply: "none_of_these_apply"
        case .preferNotToAnswer: "prefer_not_to_answer"
        case .womenOwnedBusiness: "women_owned_business"
        case .other(let value): value
        }
    }
}

extension Stripe.AccountBusinessProfile {
    public enum MinorityOwnedBusinessDesignation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lgbtqiOwnedBusiness
        case minorityOwnedBusiness
        case noneOfTheseApply
        case preferNotToAnswer
        case womenOwnedBusiness
        case other(String)
    }
}
