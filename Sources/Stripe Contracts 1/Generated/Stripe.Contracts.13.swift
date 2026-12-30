import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_4

extension StripeContracts1.V2.Core {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClaimableSandboxes: ClaimableSandboxes.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts1.V2.Core.ClaimableSandboxes.Request.CreateHeaders,
                _ request: StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2CoreClaimableSandbox
            func get(id: String, _ query: StripeContracts1.V2.Core.ClaimableSandboxes.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.V2CoreClaimableSandbox
            func renewOnboardingLink(
                id: String,
                _ headers: StripeContracts1.V2.Core.ClaimableSandboxes.Request.RenewOnboardingLinkHeaders,
                _ request: StripeContracts1.V2.Core.ClaimableSandboxes.Request.RenewOnboardingLink
            ) async throws(Stripe.Failure) -> Stripe.V2CoreClaimableSandbox
        }
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes: HTTP.Interface {}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/claimable_sandboxes"
        HTTP.Header.record(StripeContracts1.V2.Core.ClaimableSandboxes.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create.self)
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/claimable_sandboxes"
        \.id
        HTTP.Query.form(StripeContracts1.V2.Core.ClaimableSandboxes.Request.GetQuery.self)
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.RenewOnboardingLink: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/claimable_sandboxes"
        \.id
        "renew_onboarding_link"
        HTTP.Header.record(StripeContracts1.V2.Core.ClaimableSandboxes.Request.RenewOnboardingLinkHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.ClaimableSandboxes.Request.RenewOnboardingLink.self)
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes {
    public enum Request {}
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enableMcpAccess: Bool
        public var onboardingLinkDetails: StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create.OnboardingLinkDetails
        public var prefill: StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create.Prefill
        public var channel: StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create.Channel?

        public init(
            enableMcpAccess: Bool,
            onboardingLinkDetails: StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create.OnboardingLinkDetails,
            prefill: StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create.Prefill,
            channel: StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create.Channel? = nil
        ) {
            self.enableMcpAccess = enableMcpAccess
            self.onboardingLinkDetails = onboardingLinkDetails
            self.prefill = prefill
            self.channel = channel
        }
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request {
    public struct RenewOnboardingLinkHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenewOnboardingLink: Hashable, Sendable, JSON.Coded {
        public var onboardingLinkDetails: StripeContracts1.V2.Core.ClaimableSandboxes.Request.RenewOnboardingLink.OnboardingLinkDetails?

        public init(onboardingLinkDetails: StripeContracts1.V2.Core.ClaimableSandboxes.Request.RenewOnboardingLink.OnboardingLinkDetails? = nil) {
            self.onboardingLinkDetails = onboardingLinkDetails
        }
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "testing": .testing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .testing: "testing"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case testing
        case other(String)
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnboardingLinkDetails: Hashable, Sendable, JSON.Coded {
        public var refreshUrl: String
        public var returnUrl: String?

        public init(refreshUrl: String, returnUrl: String? = nil) {
            self.refreshUrl = refreshUrl
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prefill: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var email: String
        public var name: String?

        public init(country: String, email: String, name: String? = nil) {
            self.country = country
            self.email = email
            self.name = name
        }
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request.RenewOnboardingLinkHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request.RenewOnboardingLinkHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.ClaimableSandboxes.Request.RenewOnboardingLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnboardingLinkDetails: Hashable, Sendable, JSON.Coded {
        public var refreshUrl: String?
        public var returnUrl: String?

        public init(refreshUrl: String? = nil, returnUrl: String? = nil) {
            self.refreshUrl = refreshUrl
            self.returnUrl = returnUrl
        }
    }
}
