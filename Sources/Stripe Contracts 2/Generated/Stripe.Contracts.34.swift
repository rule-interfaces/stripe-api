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
    public struct AccountEvaluations: AccountEvaluations.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts2.V2.Signals.AccountEvaluations.Request.CreateHeaders,
                _ request: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2SignalsAccountEvaluation
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2SignalsAccountEvaluation
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations: HTTP.Interface {}

extension StripeContracts2.V2.Signals.AccountEvaluations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/signals/account_evaluations"
        HTTP.Header.record(StripeContracts2.V2.Signals.AccountEvaluations.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.self)
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/signals/account_evaluations"
        \.id
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations {
    public enum Request {}
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountDetails: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails
        public var requestedSignals: [StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.RequestedSignals]
        public var accountActivityDetails: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails?

        public init(
            accountDetails: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails,
            requestedSignals: [StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.RequestedSignals],
            accountActivityDetails: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails? = nil
        ) {
            self.accountDetails = accountDetails
            self.requestedSignals = requestedSignals
            self.accountActivityDetails = accountActivityDetails
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.LoginAttempt.ClientDetails {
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

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.LoginAttempt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientDetails: Hashable, Sendable, JSON.Coded {
        public var data: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.LoginAttempt.ClientDetails.Data?
        public var radarSession: String?

        public init(data: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.LoginAttempt.ClientDetails.Data? = nil, radarSession: String? = nil) {
            self.data = data
            self.radarSession = radarSession
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.RegistrationAttempt.ClientDetails {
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

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.RegistrationAttempt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientDetails: Hashable, Sendable, JSON.Coded {
        public var data: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.RegistrationAttempt.ClientDetails.Data?
        public var radarSession: String?

        public init(data: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.RegistrationAttempt.ClientDetails.Data? = nil, radarSession: String? = nil) {
            self.data = data
            self.radarSession = radarSession
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "login_attempt": .loginAttempt
            case "registration_attempt": .registrationAttempt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .loginAttempt: "login_attempt"
        case .registrationAttempt: "registration_attempt"
        case .other(let value): value
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginAttempt: Hashable, Sendable, JSON.Coded {
        public var clientDetails: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.LoginAttempt.ClientDetails

        public init(clientDetails: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.LoginAttempt.ClientDetails) {
            self.clientDetails = clientDetails
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationAttempt: Hashable, Sendable, JSON.Coded {
        public var clientDetails: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.RegistrationAttempt.ClientDetails

        public init(clientDetails: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.RegistrationAttempt.ClientDetails) {
            self.clientDetails = clientDetails
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case loginAttempt
        case registrationAttempt
        case other(String)
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var type: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.TypeValue
        public var loginAttempt: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.LoginAttempt?
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var registrationAttempt: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.RegistrationAttempt?

        public init(
            type: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.TypeValue,
            loginAttempt: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.LoginAttempt? = nil,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            registrationAttempt: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data.RegistrationAttempt? = nil
        ) {
            self.type = type
            self.loginAttempt = loginAttempt
            self.occurredAt = occurredAt
            self.registrationAttempt = registrationAttempt
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data.Defaults {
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

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessDetails: Hashable, Sendable, JSON.Coded {
        public var registeredName: String?

        public init(registeredName: String? = nil) {
            self.registeredName = registeredName
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Defaults: Hashable, Sendable, JSON.Coded {
        public var profile: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data.Defaults.Profile

        public init(profile: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data.Defaults.Profile) {
            self.profile = profile
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        public var businessDetails: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data.Identity.BusinessDetails

        public init(businessDetails: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data.Identity.BusinessDetails) {
            self.businessDetails = businessDetails
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var contactEmail: String?
        public var defaults: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data.Defaults?
        public var identity: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data.Identity?

        public init(
            contactEmail: String? = nil,
            defaults: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data.Defaults? = nil,
            identity: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data.Identity? = nil
        ) {
            self.contactEmail = contactEmail
            self.defaults = defaults
            self.identity = identity
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.RequestedSignals {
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

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountActivityDetails: Hashable, Sendable, JSON.Coded {
        public var accountActivity: String?
        public var data: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data?

        public init(accountActivity: String? = nil, data: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountActivityDetails.Data? = nil) {
            self.accountActivity = accountActivity
            self.data = data
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountDetails: Hashable, Sendable, JSON.Coded {
        public var account: String?
        public var customer: String?
        public var data: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data?

        public init(account: String? = nil, customer: String? = nil, data: StripeContracts2.V2.Signals.AccountEvaluations.Request.Create.AccountDetails.Data? = nil) {
            self.account = account
            self.customer = customer
            self.data = data
        }
    }
}

extension StripeContracts2.V2.Signals.AccountEvaluations.Request.Create {
    public enum RequestedSignals: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fraudulentWebsite
        case userAccountSharing
        case userMultiAccounting
        case other(String)
    }
}
