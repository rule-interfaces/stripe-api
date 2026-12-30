public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_4

extension StripeContracts2.V2.Signals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountActivities: AccountActivities.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts2.V2.Signals.AccountActivities.Request.CreateHeaders,
                _ request: StripeContracts2.V2.Signals.AccountActivities.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2SignalsAccountActivity
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2SignalsAccountActivity
            func delete(id: String, _ headers: StripeContracts2.V2.Signals.AccountActivities.Request.DeleteHeaders) async throws(Stripe.Failure) -> Stripe.V2DeletedObject
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities: HTTP.Interface {}

extension StripeContracts2.V2.Signals.AccountActivities.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/signals/account_activities"
        HTTP.Header.record(StripeContracts2.V2.Signals.AccountActivities.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts2.V2.Signals.AccountActivities.Request.Create.self)
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/signals/account_activities"
        \.id
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/signals/account_activities"
        \.id
        HTTP.Header.record(StripeContracts2.V2.Signals.AccountActivities.Request.DeleteHeaders.self)
    }
}

extension StripeContracts2.V2.Signals.AccountActivities {
    public enum Request {}
}

extension StripeContracts2.V2.Signals.AccountActivities.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: StripeContracts2.V2.Signals.AccountActivities.Request.Create.TypeValue
        public var accountDetails: StripeContracts2.V2.Signals.AccountActivities.Request.Create.AccountDetails?
        public var accountEvaluation: String?
        public var loginAttempt: StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginAttempt?
        public var loginDecision: StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginDecision?
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var registrationAttempt: StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationAttempt?
        public var registrationDecision: StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationDecision?

        public init(
            type: StripeContracts2.V2.Signals.AccountActivities.Request.Create.TypeValue,
            accountDetails: StripeContracts2.V2.Signals.AccountActivities.Request.Create.AccountDetails? = nil,
            accountEvaluation: String? = nil,
            loginAttempt: StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginAttempt? = nil,
            loginDecision: StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginDecision? = nil,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            registrationAttempt: StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationAttempt? = nil,
            registrationDecision: StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationDecision? = nil
        ) {
            self.type = type
            self.accountDetails = accountDetails
            self.accountEvaluation = accountEvaluation
            self.loginAttempt = loginAttempt
            self.loginDecision = loginDecision
            self.occurredAt = occurredAt
            self.registrationAttempt = registrationAttempt
            self.registrationDecision = registrationDecision
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create.AccountDetails.Data.Defaults {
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

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create.AccountDetails.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Defaults: Hashable, Sendable, JSON.Coded {
        public var profile: StripeContracts2.V2.Signals.AccountActivities.Request.Create.AccountDetails.Data.Defaults.Profile

        public init(profile: StripeContracts2.V2.Signals.AccountActivities.Request.Create.AccountDetails.Data.Defaults.Profile) {
            self.profile = profile
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create.AccountDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var contactEmail: String?
        public var defaults: StripeContracts2.V2.Signals.AccountActivities.Request.Create.AccountDetails.Data.Defaults?

        public init(contactEmail: String? = nil, defaults: StripeContracts2.V2.Signals.AccountActivities.Request.Create.AccountDetails.Data.Defaults? = nil) {
            self.contactEmail = contactEmail
            self.defaults = defaults
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginAttempt.ClientDetails {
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

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginAttempt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientDetails: Hashable, Sendable, JSON.Coded {
        public var data: StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginAttempt.ClientDetails.Data?
        public var radarSession: String?

        public init(data: StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginAttempt.ClientDetails.Data? = nil, radarSession: String? = nil) {
            self.data = data
            self.radarSession = radarSession
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginDecision.Status {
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

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginDecision {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case blocked
        case restricted
        case other(String)
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationAttempt.ClientDetails {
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

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationAttempt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientDetails: Hashable, Sendable, JSON.Coded {
        public var data: StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationAttempt.ClientDetails.Data?
        public var radarSession: String?

        public init(data: StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationAttempt.ClientDetails.Data? = nil, radarSession: String? = nil) {
            self.data = data
            self.radarSession = radarSession
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationDecision.Status {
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

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationDecision {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case blocked
        case restricted
        case other(String)
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create.TypeValue {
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

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountDetails: Hashable, Sendable, JSON.Coded {
        public var account: String?
        public var customer: String?
        public var data: StripeContracts2.V2.Signals.AccountActivities.Request.Create.AccountDetails.Data?

        public init(account: String? = nil, customer: String? = nil, data: StripeContracts2.V2.Signals.AccountActivities.Request.Create.AccountDetails.Data? = nil) {
            self.account = account
            self.customer = customer
            self.data = data
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginAttempt: Hashable, Sendable, JSON.Coded {
        public var clientDetails: StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginAttempt.ClientDetails

        public init(clientDetails: StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginAttempt.ClientDetails) {
            self.clientDetails = clientDetails
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginDecision: Hashable, Sendable, JSON.Coded {
        public var status: StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginDecision.Status

        public init(status: StripeContracts2.V2.Signals.AccountActivities.Request.Create.LoginDecision.Status) {
            self.status = status
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationAttempt: Hashable, Sendable, JSON.Coded {
        public var clientDetails: StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationAttempt.ClientDetails

        public init(clientDetails: StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationAttempt.ClientDetails) {
            self.clientDetails = clientDetails
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationDecision: Hashable, Sendable, JSON.Coded {
        public var status: StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationDecision.Status

        public init(status: StripeContracts2.V2.Signals.AccountActivities.Request.Create.RegistrationDecision.Status) {
            self.status = status
        }
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case loginAttempt
        case loginDecision
        case registrationAttempt
        case registrationDecision
        case other(String)
    }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.DeleteHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.V2.Signals.AccountActivities.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
