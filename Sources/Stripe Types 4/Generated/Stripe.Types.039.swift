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
    public struct V2SignalsAccountEvaluation: Hashable, Sendable, JSON.Coded {
        public var accountDetails: Stripe.V2SignalsAccountEvaluation.AccountDetails
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2SignalsAccountEvaluation.Object
        public var pendingSignals: [Stripe.V2SignalsAccountEvaluation.PendingSignals]
        public var requestedSignals: [Stripe.V2SignalsAccountEvaluation.RequestedSignals]
        public var accountActivityDetails: Stripe.V2SignalsAccountEvaluation.AccountActivityDetails?
        public var evaluatedSignals: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals?

        public init(
            accountDetails: Stripe.V2SignalsAccountEvaluation.AccountDetails,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            pendingSignals: [Stripe.V2SignalsAccountEvaluation.PendingSignals],
            requestedSignals: [Stripe.V2SignalsAccountEvaluation.RequestedSignals],
            accountActivityDetails: Stripe.V2SignalsAccountEvaluation.AccountActivityDetails? = nil,
            evaluatedSignals: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals? = nil
        ) {
            self.accountDetails = accountDetails
            self.created = created
            self.id = id
            self.livemode = livemode
            self.pendingSignals = pendingSignals
            self.requestedSignals = requestedSignals
            self.accountActivityDetails = accountActivityDetails
            self.evaluatedSignals = evaluatedSignals
            self.object = .v2SignalsAccountEvaluation
        }

        private init(
            accountDetails: Stripe.V2SignalsAccountEvaluation.AccountDetails,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2SignalsAccountEvaluation.Object,
            pendingSignals: [Stripe.V2SignalsAccountEvaluation.PendingSignals],
            requestedSignals: [Stripe.V2SignalsAccountEvaluation.RequestedSignals],
            accountActivityDetails: Stripe.V2SignalsAccountEvaluation.AccountActivityDetails?,
            evaluatedSignals: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals?
        ) {
            self.accountDetails = accountDetails
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.pendingSignals = pendingSignals
            self.requestedSignals = requestedSignals
            self.accountActivityDetails = accountActivityDetails
            self.evaluatedSignals = evaluatedSignals
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation.AccountDetails.Data.Defaults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var businessUrl: String
        public var doingBusinessAs: String?
        public var productDescription: String?

        public init(businessUrl: String, doingBusinessAs: String? = nil, productDescription: String? = nil) {
            self.businessUrl = businessUrl
            self.doingBusinessAs = doingBusinessAs
            self.productDescription = productDescription
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation.AccountDetails.Data.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessDetails: Hashable, Sendable, JSON.Coded {
        public var registeredName: String?

        public init(registeredName: String? = nil) {
            self.registeredName = registeredName
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation.AccountDetails.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Defaults: Hashable, Sendable, JSON.Coded {
        public var profile: Stripe.V2SignalsAccountEvaluation.AccountDetails.Data.Defaults.Profile

        public init(profile: Stripe.V2SignalsAccountEvaluation.AccountDetails.Data.Defaults.Profile) {
            self.profile = profile
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation.AccountDetails.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        public var businessDetails: Stripe.V2SignalsAccountEvaluation.AccountDetails.Data.Identity.BusinessDetails

        public init(businessDetails: Stripe.V2SignalsAccountEvaluation.AccountDetails.Data.Identity.BusinessDetails) {
            self.businessDetails = businessDetails
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation.AccountDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var contactEmail: String?
        public var defaults: Stripe.V2SignalsAccountEvaluation.AccountDetails.Data.Defaults?
        public var identity: Stripe.V2SignalsAccountEvaluation.AccountDetails.Data.Identity?

        public init(
            contactEmail: String? = nil,
            defaults: Stripe.V2SignalsAccountEvaluation.AccountDetails.Data.Defaults? = nil,
            identity: Stripe.V2SignalsAccountEvaluation.AccountDetails.Data.Identity? = nil
        ) {
            self.contactEmail = contactEmail
            self.defaults = defaults
            self.identity = identity
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.FraudulentWebsite.RiskLevel {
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

extension Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.FraudulentWebsite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalDetails: Hashable, Sendable, JSON.Coded {
        public var explanation: String

        public init(explanation: String) {
            self.explanation = explanation
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.FraudulentWebsite {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevated
        case highest
        case low
        case normal
        case unknown
        case other(String)
    }
}

extension Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.UserAccountSharing.RiskLevel {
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

extension Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.UserAccountSharing {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevated
        case highest
        case low
        case normal
        case unknown
        case other(String)
    }
}

extension Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.UserMultiAccounting.RiskLevel {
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

extension Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.UserMultiAccounting {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevated
        case highest
        case low
        case normal
        case unknown
        case other(String)
    }
}

extension Stripe.V2SignalsAccountEvaluation.EvaluatedSignals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudulentWebsite: Hashable, Sendable, JSON.Coded {
        public var riskLevel: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.FraudulentWebsite.RiskLevel
        public var additionalDetails: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.FraudulentWebsite.AdditionalDetails?
        public var evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var signal: String?

        public init(
            riskLevel: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.FraudulentWebsite.RiskLevel,
            additionalDetails: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.FraudulentWebsite.AdditionalDetails? = nil,
            evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            signal: String? = nil
        ) {
            self.riskLevel = riskLevel
            self.additionalDetails = additionalDetails
            self.evaluatedAt = evaluatedAt
            self.signal = signal
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation.EvaluatedSignals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAccountSharing: Hashable, Sendable, JSON.Coded {
        public var riskLevel: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.UserAccountSharing.RiskLevel
        public var evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var score: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var signal: String?

        public init(
            riskLevel: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.UserAccountSharing.RiskLevel,
            evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            score: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            signal: String? = nil
        ) {
            self.riskLevel = riskLevel
            self.evaluatedAt = evaluatedAt
            self.score = score
            self.signal = signal
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation.EvaluatedSignals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMultiAccounting: Hashable, Sendable, JSON.Coded {
        public var riskLevel: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.UserMultiAccounting.RiskLevel
        public var evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var score: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var signal: String?

        public init(
            riskLevel: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.UserMultiAccounting.RiskLevel,
            evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            score: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            signal: String? = nil
        ) {
            self.riskLevel = riskLevel
            self.evaluatedAt = evaluatedAt
            self.score = score
            self.signal = signal
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation.Object {
    public var description: String { rawValue }
}

extension Stripe.V2SignalsAccountEvaluation.PendingSignals {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fraudulent_website": .fraudulentWebsite
            case "user_account_sharing": .userAccountSharing
            case "user_multi_accounting": .userMultiAccounting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fraudulentWebsite: "fraudulent_website"
        case .userAccountSharing: "user_account_sharing"
        case .userMultiAccounting: "user_multi_accounting"
        case .other(let value): value
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation.RequestedSignals {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fraudulent_website": .fraudulentWebsite
            case "user_account_sharing": .userAccountSharing
            case "user_multi_accounting": .userMultiAccounting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fraudulentWebsite: "fraudulent_website"
        case .userAccountSharing: "user_account_sharing"
        case .userMultiAccounting: "user_multi_accounting"
        case .other(let value): value
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountActivityDetails: Hashable, Sendable, JSON.Coded {
        public var accountActivity: String?

        public init(accountActivity: String? = nil) {
            self.accountActivity = accountActivity
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountDetails: Hashable, Sendable, JSON.Coded {
        public var account: String?
        public var customer: String?
        public var data: Stripe.V2SignalsAccountEvaluation.AccountDetails.Data?

        public init(account: String? = nil, customer: String? = nil, data: Stripe.V2SignalsAccountEvaluation.AccountDetails.Data? = nil) {
            self.account = account
            self.customer = customer
            self.data = data
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatedSignals: Hashable, Sendable, JSON.Coded {
        public var fraudulentWebsite: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.FraudulentWebsite?
        public var userAccountSharing: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.UserAccountSharing?
        public var userMultiAccounting: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.UserMultiAccounting?

        public init(
            fraudulentWebsite: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.FraudulentWebsite? = nil,
            userAccountSharing: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.UserAccountSharing? = nil,
            userMultiAccounting: Stripe.V2SignalsAccountEvaluation.EvaluatedSignals.UserMultiAccounting? = nil
        ) {
            self.fraudulentWebsite = fraudulentWebsite
            self.userAccountSharing = userAccountSharing
            self.userMultiAccounting = userMultiAccounting
        }
    }
}

extension Stripe.V2SignalsAccountEvaluation {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2SignalsAccountEvaluation = "v2.signals.account_evaluation"
    }
}

extension Stripe.V2SignalsAccountEvaluation {
    public enum PendingSignals: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fraudulentWebsite
        case userAccountSharing
        case userMultiAccounting
        case other(String)
    }
}

extension Stripe.V2SignalsAccountEvaluation {
    public enum RequestedSignals: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fraudulentWebsite
        case userAccountSharing
        case userMultiAccounting
        case other(String)
    }
}
