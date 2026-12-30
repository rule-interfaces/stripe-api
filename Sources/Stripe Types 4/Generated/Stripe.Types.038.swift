public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2SignalsAccountActivity: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2SignalsAccountActivity.Object
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var type: Stripe.V2SignalsAccountActivity.TypeValue
        public var accountDetails: Stripe.V2SignalsAccountActivity.AccountDetails?
        public var accountEvaluation: String?
        public var loginAttempt: Stripe.V2SignalsAccountActivity.LoginAttempt?
        public var loginDecision: Stripe.V2SignalsAccountActivity.LoginDecision?
        public var registrationAttempt: Stripe.V2SignalsAccountActivity.RegistrationAttempt?
        public var registrationDecision: Stripe.V2SignalsAccountActivity.RegistrationDecision?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Stripe.V2SignalsAccountActivity.TypeValue,
            accountDetails: Stripe.V2SignalsAccountActivity.AccountDetails? = nil,
            accountEvaluation: String? = nil,
            loginAttempt: Stripe.V2SignalsAccountActivity.LoginAttempt? = nil,
            loginDecision: Stripe.V2SignalsAccountActivity.LoginDecision? = nil,
            registrationAttempt: Stripe.V2SignalsAccountActivity.RegistrationAttempt? = nil,
            registrationDecision: Stripe.V2SignalsAccountActivity.RegistrationDecision? = nil
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.occurredAt = occurredAt
            self.type = type
            self.accountDetails = accountDetails
            self.accountEvaluation = accountEvaluation
            self.loginAttempt = loginAttempt
            self.loginDecision = loginDecision
            self.registrationAttempt = registrationAttempt
            self.registrationDecision = registrationDecision
            self.object = .v2SignalsAccountActivity
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2SignalsAccountActivity.Object,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Stripe.V2SignalsAccountActivity.TypeValue,
            accountDetails: Stripe.V2SignalsAccountActivity.AccountDetails?,
            accountEvaluation: String?,
            loginAttempt: Stripe.V2SignalsAccountActivity.LoginAttempt?,
            loginDecision: Stripe.V2SignalsAccountActivity.LoginDecision?,
            registrationAttempt: Stripe.V2SignalsAccountActivity.RegistrationAttempt?,
            registrationDecision: Stripe.V2SignalsAccountActivity.RegistrationDecision?
        ) {
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.occurredAt = occurredAt
            self.type = type
            self.accountDetails = accountDetails
            self.accountEvaluation = accountEvaluation
            self.loginAttempt = loginAttempt
            self.loginDecision = loginDecision
            self.registrationAttempt = registrationAttempt
            self.registrationDecision = registrationDecision
        }
    }
}

extension Stripe.V2SignalsAccountActivity.AccountDetails.Data.Defaults {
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

extension Stripe.V2SignalsAccountActivity.AccountDetails.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Defaults: Hashable, Sendable, JSON.Coded {
        public var profile: Stripe.V2SignalsAccountActivity.AccountDetails.Data.Defaults.Profile

        public init(profile: Stripe.V2SignalsAccountActivity.AccountDetails.Data.Defaults.Profile) {
            self.profile = profile
        }
    }
}

extension Stripe.V2SignalsAccountActivity.AccountDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var contactEmail: String?
        public var defaults: Stripe.V2SignalsAccountActivity.AccountDetails.Data.Defaults?

        public init(contactEmail: String? = nil, defaults: Stripe.V2SignalsAccountActivity.AccountDetails.Data.Defaults? = nil) {
            self.contactEmail = contactEmail
            self.defaults = defaults
        }
    }
}

extension Stripe.V2SignalsAccountActivity.LoginAttempt.ClientDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var referrer: String?
        public var userAgent: String?

        public init(ip: String, referrer: String? = nil, userAgent: String? = nil) {
            self.ip = ip
            self.referrer = referrer
            self.userAgent = userAgent
        }
    }
}

extension Stripe.V2SignalsAccountActivity.LoginAttempt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientDetails: Hashable, Sendable, JSON.Coded {
        public var data: Stripe.V2SignalsAccountActivity.LoginAttempt.ClientDetails.Data?
        public var radarSession: String?

        public init(data: Stripe.V2SignalsAccountActivity.LoginAttempt.ClientDetails.Data? = nil, radarSession: String? = nil) {
            self.data = data
            self.radarSession = radarSession
        }
    }
}

extension Stripe.V2SignalsAccountActivity.LoginDecision.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allowed": .allowed
            case "blocked": .blocked
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "allowed"
        case .blocked: "blocked"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension Stripe.V2SignalsAccountActivity.LoginDecision {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case blocked
        case restricted
        case other(String)
    }
}

extension Stripe.V2SignalsAccountActivity.Object {
    public var description: String { rawValue }
}

extension Stripe.V2SignalsAccountActivity.RegistrationAttempt.ClientDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var referrer: String?
        public var userAgent: String?

        public init(ip: String, referrer: String? = nil, userAgent: String? = nil) {
            self.ip = ip
            self.referrer = referrer
            self.userAgent = userAgent
        }
    }
}

extension Stripe.V2SignalsAccountActivity.RegistrationAttempt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientDetails: Hashable, Sendable, JSON.Coded {
        public var data: Stripe.V2SignalsAccountActivity.RegistrationAttempt.ClientDetails.Data?
        public var radarSession: String?

        public init(data: Stripe.V2SignalsAccountActivity.RegistrationAttempt.ClientDetails.Data? = nil, radarSession: String? = nil) {
            self.data = data
            self.radarSession = radarSession
        }
    }
}

extension Stripe.V2SignalsAccountActivity.RegistrationDecision.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allowed": .allowed
            case "blocked": .blocked
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "allowed"
        case .blocked: "blocked"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension Stripe.V2SignalsAccountActivity.RegistrationDecision {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case blocked
        case restricted
        case other(String)
    }
}

extension Stripe.V2SignalsAccountActivity.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "login_attempt": .loginAttempt
            case "login_decision": .loginDecision
            case "registration_attempt": .registrationAttempt
            case "registration_decision": .registrationDecision
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .loginAttempt: "login_attempt"
        case .loginDecision: "login_decision"
        case .registrationAttempt: "registration_attempt"
        case .registrationDecision: "registration_decision"
        case .other(let value): value
        }
    }
}

extension Stripe.V2SignalsAccountActivity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountDetails: Hashable, Sendable, JSON.Coded {
        public var account: String?
        public var customer: String?
        public var data: Stripe.V2SignalsAccountActivity.AccountDetails.Data?

        public init(account: String? = nil, customer: String? = nil, data: Stripe.V2SignalsAccountActivity.AccountDetails.Data? = nil) {
            self.account = account
            self.customer = customer
            self.data = data
        }
    }
}

extension Stripe.V2SignalsAccountActivity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginAttempt: Hashable, Sendable, JSON.Coded {
        public var clientDetails: Stripe.V2SignalsAccountActivity.LoginAttempt.ClientDetails

        public init(clientDetails: Stripe.V2SignalsAccountActivity.LoginAttempt.ClientDetails) {
            self.clientDetails = clientDetails
        }
    }
}

extension Stripe.V2SignalsAccountActivity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginDecision: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2SignalsAccountActivity.LoginDecision.Status

        public init(status: Stripe.V2SignalsAccountActivity.LoginDecision.Status) {
            self.status = status
        }
    }
}

extension Stripe.V2SignalsAccountActivity {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2SignalsAccountActivity = "v2.signals.account_activity"
    }
}

extension Stripe.V2SignalsAccountActivity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationAttempt: Hashable, Sendable, JSON.Coded {
        public var clientDetails: Stripe.V2SignalsAccountActivity.RegistrationAttempt.ClientDetails

        public init(clientDetails: Stripe.V2SignalsAccountActivity.RegistrationAttempt.ClientDetails) {
            self.clientDetails = clientDetails
        }
    }
}

extension Stripe.V2SignalsAccountActivity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationDecision: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2SignalsAccountActivity.RegistrationDecision.Status

        public init(status: Stripe.V2SignalsAccountActivity.RegistrationDecision.Status) {
            self.status = status
        }
    }
}

extension Stripe.V2SignalsAccountActivity {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case loginAttempt
        case loginDecision
        case registrationAttempt
        case registrationDecision
        case other(String)
    }
}
