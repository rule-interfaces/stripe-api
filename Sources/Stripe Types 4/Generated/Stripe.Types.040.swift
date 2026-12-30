public import Coder
public import Decimal
public import IETF_RFC_3339
public import JSON
import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2SignalsAccountSignal: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2SignalsAccountSignal.Object
        public var type: Stripe.V2SignalsAccountSignal.TypeValue
        public var accountDetails: Stripe.V2SignalsAccountSignal.AccountDetails?
        public var accountEvaluation: String?
        public var fraudulentMerchant: Stripe.V2SignalsAccountSignal.FraudulentMerchant?
        public var fraudulentWebsite: Stripe.V2SignalsAccountSignal.FraudulentWebsite?
        public var userAccountSharing: Stripe.V2SignalsAccountSignal.UserAccountSharing?
        public var userMultiAccounting: Stripe.V2SignalsAccountSignal.UserMultiAccounting?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            type: Stripe.V2SignalsAccountSignal.TypeValue,
            accountDetails: Stripe.V2SignalsAccountSignal.AccountDetails? = nil,
            accountEvaluation: String? = nil,
            fraudulentMerchant: Stripe.V2SignalsAccountSignal.FraudulentMerchant? = nil,
            fraudulentWebsite: Stripe.V2SignalsAccountSignal.FraudulentWebsite? = nil,
            userAccountSharing: Stripe.V2SignalsAccountSignal.UserAccountSharing? = nil,
            userMultiAccounting: Stripe.V2SignalsAccountSignal.UserMultiAccounting? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.type = type
            self.accountDetails = accountDetails
            self.accountEvaluation = accountEvaluation
            self.fraudulentMerchant = fraudulentMerchant
            self.fraudulentWebsite = fraudulentWebsite
            self.userAccountSharing = userAccountSharing
            self.userMultiAccounting = userMultiAccounting
            self.object = .v2SignalsAccountSignal
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2SignalsAccountSignal.Object,
            type: Stripe.V2SignalsAccountSignal.TypeValue,
            accountDetails: Stripe.V2SignalsAccountSignal.AccountDetails?,
            accountEvaluation: String?,
            fraudulentMerchant: Stripe.V2SignalsAccountSignal.FraudulentMerchant?,
            fraudulentWebsite: Stripe.V2SignalsAccountSignal.FraudulentWebsite?,
            userAccountSharing: Stripe.V2SignalsAccountSignal.UserAccountSharing?,
            userMultiAccounting: Stripe.V2SignalsAccountSignal.UserMultiAccounting?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.type = type
            self.accountDetails = accountDetails
            self.accountEvaluation = accountEvaluation
            self.fraudulentMerchant = fraudulentMerchant
            self.fraudulentWebsite = fraudulentWebsite
            self.userAccountSharing = userAccountSharing
            self.userMultiAccounting = userMultiAccounting
        }
    }
}

extension Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails.Indicators.Impact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "decrease": .decrease
            case "neutral": .neutral
            case "slight_increase": .slightIncrease
            case "strong_increase": .strongIncrease
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decrease: "decrease"
        case .neutral: "neutral"
        case .slightIncrease: "slight_increase"
        case .strongIncrease: "strong_increase"
        case .other(let value): value
        }
    }
}

extension Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails.Indicators.Indicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank_account": .bankAccount
            case "business_information_and_account_activity": .businessInformationAndAccountActivity
            case "disputes": .disputes
            case "failures": .failures
            case "geolocation": .geolocation
            case "other": .other
            case "other_related_accounts": .otherRelatedAccounts
            case "other_transaction_activity": .otherTransactionActivity
            case "owner_email": .ownerEmail
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "bank_account"
        case .businessInformationAndAccountActivity: "business_information_and_account_activity"
        case .disputes: "disputes"
        case .failures: "failures"
        case .geolocation: "geolocation"
        case .other: "other"
        case .otherRelatedAccounts: "other_related_accounts"
        case .otherTransactionActivity: "other_transaction_activity"
        case .ownerEmail: "owner_email"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails.Indicators {
    public enum Impact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decrease
        case neutral
        case slightIncrease
        case strongIncrease
        case other(String)
    }
}

extension Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails.Indicators {
    public enum Indicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case businessInformationAndAccountActivity
        case disputes
        case failures
        case geolocation
        case other
        case otherRelatedAccounts
        case otherTransactionActivity
        case ownerEmail
        case otherValue(String)
    }
}

extension Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Indicators: Hashable, Sendable, JSON.Coded {
        public var explanation: String
        public var impact: Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails.Indicators.Impact
        public var indicator: Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails.Indicators.Indicator

        public init(
            explanation: String,
            impact: Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails.Indicators.Impact,
            indicator: Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails.Indicators.Indicator
        ) {
            self.explanation = explanation
            self.impact = impact
            self.indicator = indicator
        }
    }
}

extension Stripe.V2SignalsAccountSignal.FraudulentMerchant.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elevated": .elevated
            case "highest": .highest
            case "low": .low
            case "normal": .normal
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elevated: "elevated"
        case .highest: "highest"
        case .low: "low"
        case .normal: "normal"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Stripe.V2SignalsAccountSignal.FraudulentMerchant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalDetails: Hashable, Sendable, JSON.Coded {
        public var indicators: [Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails.Indicators]

        public init(indicators: [Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails.Indicators]) {
            self.indicators = indicators
        }
    }
}

extension Stripe.V2SignalsAccountSignal.FraudulentMerchant {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevated
        case highest
        case low
        case normal
        case unknown
        case other(String)
    }
}

extension Stripe.V2SignalsAccountSignal.FraudulentWebsite.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elevated": .elevated
            case "highest": .highest
            case "low": .low
            case "normal": .normal
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elevated: "elevated"
        case .highest: "highest"
        case .low: "low"
        case .normal: "normal"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Stripe.V2SignalsAccountSignal.FraudulentWebsite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalDetails: Hashable, Sendable, JSON.Coded {
        public var explanation: String

        public init(explanation: String) {
            self.explanation = explanation
        }
    }
}

extension Stripe.V2SignalsAccountSignal.FraudulentWebsite {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevated
        case highest
        case low
        case normal
        case unknown
        case other(String)
    }
}

extension Stripe.V2SignalsAccountSignal.Object {
    public var description: String { rawValue }
}

extension Stripe.V2SignalsAccountSignal.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fraudulent_merchant": .fraudulentMerchant
            case "fraudulent_website": .fraudulentWebsite
            case "user_account_sharing": .userAccountSharing
            case "user_multi_accounting": .userMultiAccounting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fraudulentMerchant: "fraudulent_merchant"
        case .fraudulentWebsite: "fraudulent_website"
        case .userAccountSharing: "user_account_sharing"
        case .userMultiAccounting: "user_multi_accounting"
        case .other(let value): value
        }
    }
}

extension Stripe.V2SignalsAccountSignal.UserAccountSharing.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elevated": .elevated
            case "highest": .highest
            case "low": .low
            case "normal": .normal
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elevated: "elevated"
        case .highest: "highest"
        case .low: "low"
        case .normal: "normal"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Stripe.V2SignalsAccountSignal.UserAccountSharing {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevated
        case highest
        case low
        case normal
        case unknown
        case other(String)
    }
}

extension Stripe.V2SignalsAccountSignal.UserMultiAccounting.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elevated": .elevated
            case "highest": .highest
            case "low": .low
            case "normal": .normal
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elevated: "elevated"
        case .highest: "highest"
        case .low: "low"
        case .normal: "normal"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Stripe.V2SignalsAccountSignal.UserMultiAccounting {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevated
        case highest
        case low
        case normal
        case unknown
        case other(String)
    }
}

extension Stripe.V2SignalsAccountSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountDetails: Hashable, Sendable, JSON.Coded {
        public var account: String?
        public var customer: String?

        public init(account: String? = nil, customer: String? = nil) {
            self.account = account
            self.customer = customer
        }
    }
}

extension Stripe.V2SignalsAccountSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudulentMerchant: Hashable, Sendable, JSON.Coded {
        public var riskLevel: Stripe.V2SignalsAccountSignal.FraudulentMerchant.RiskLevel
        public var additionalDetails: Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails?
        public var probability: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            riskLevel: Stripe.V2SignalsAccountSignal.FraudulentMerchant.RiskLevel,
            additionalDetails: Stripe.V2SignalsAccountSignal.FraudulentMerchant.AdditionalDetails? = nil,
            probability: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.riskLevel = riskLevel
            self.additionalDetails = additionalDetails
            self.probability = probability
        }
    }
}

extension Stripe.V2SignalsAccountSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudulentWebsite: Hashable, Sendable, JSON.Coded {
        public var riskLevel: Stripe.V2SignalsAccountSignal.FraudulentWebsite.RiskLevel
        public var additionalDetails: Stripe.V2SignalsAccountSignal.FraudulentWebsite.AdditionalDetails?

        public init(riskLevel: Stripe.V2SignalsAccountSignal.FraudulentWebsite.RiskLevel, additionalDetails: Stripe.V2SignalsAccountSignal.FraudulentWebsite.AdditionalDetails? = nil) {
            self.riskLevel = riskLevel
            self.additionalDetails = additionalDetails
        }
    }
}

extension Stripe.V2SignalsAccountSignal {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2SignalsAccountSignal = "v2.signals.account_signal"
    }
}

extension Stripe.V2SignalsAccountSignal {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fraudulentMerchant
        case fraudulentWebsite
        case userAccountSharing
        case userMultiAccounting
        case other(String)
    }
}

extension Stripe.V2SignalsAccountSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAccountSharing: Hashable, Sendable, JSON.Coded {
        public var riskLevel: Stripe.V2SignalsAccountSignal.UserAccountSharing.RiskLevel
        public var score: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(riskLevel: Stripe.V2SignalsAccountSignal.UserAccountSharing.RiskLevel, score: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.riskLevel = riskLevel
            self.score = score
        }
    }
}

extension Stripe.V2SignalsAccountSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMultiAccounting: Hashable, Sendable, JSON.Coded {
        public var riskLevel: Stripe.V2SignalsAccountSignal.UserMultiAccounting.RiskLevel
        public var score: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(riskLevel: Stripe.V2SignalsAccountSignal.UserMultiAccounting.RiskLevel, score: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.riskLevel = riskLevel
            self.score = score
        }
    }
}
