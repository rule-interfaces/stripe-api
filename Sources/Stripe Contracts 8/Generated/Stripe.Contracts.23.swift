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
import JSON
public import Stripe_Types
public import Stripe_Types_6

extension StripeContracts8.Terminal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OnboardingLinks: OnboardingLinks.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts8.Terminal.OnboardingLinks.Request.CreateHeaders,
                _ request: StripeContracts8.Terminal.OnboardingLinks.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TerminalOnboardingLink
        }
    }
}

extension StripeContracts8.Terminal.OnboardingLinks: HTTP.Interface {}

extension StripeContracts8.Terminal.OnboardingLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/onboarding_links"
        HTTP.Header.record(StripeContracts8.Terminal.OnboardingLinks.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.OnboardingLinks.Request.Create.self)
    }
}

extension StripeContracts8.Terminal.OnboardingLinks {
    public enum Request {}
}

extension StripeContracts8.Terminal.OnboardingLinks.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.OnboardingLinks.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var linkOptions: StripeContracts8.Terminal.OnboardingLinks.Request.Create.LinkOptions
        public let linkType: StripeContracts8.Terminal.OnboardingLinks.Request.Create.LinkType
        public var expand: [String]?
        public var onBehalfOf: String?

        public init(linkOptions: StripeContracts8.Terminal.OnboardingLinks.Request.Create.LinkOptions, expand: [String]? = nil, onBehalfOf: String? = nil) {
            self.linkOptions = linkOptions
            self.expand = expand
            self.onBehalfOf = onBehalfOf
            self.linkType = .appleTermsAndConditions
        }

        private init(
            linkOptions: StripeContracts8.Terminal.OnboardingLinks.Request.Create.LinkOptions,
            linkType: StripeContracts8.Terminal.OnboardingLinks.Request.Create.LinkType,
            expand: [String]?,
            onBehalfOf: String?
        ) {
            self.linkOptions = linkOptions
            self.linkType = linkType
            self.expand = expand
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension StripeContracts8.Terminal.OnboardingLinks.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.OnboardingLinks.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.OnboardingLinks.Request.Create.LinkOptions {
    @Form(keys: .snake)
    public struct AppleTermsAndConditions: Hashable, Sendable, Form.Coded {
        public var merchantDisplayName: String
        public var allowRelinking: Bool?

        public init(merchantDisplayName: String, allowRelinking: Bool? = nil) {
            self.merchantDisplayName = merchantDisplayName
            self.allowRelinking = allowRelinking
        }
    }
}

extension StripeContracts8.Terminal.OnboardingLinks.Request.Create.LinkType {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.OnboardingLinks.Request.Create {
    @Form(keys: .snake)
    public struct LinkOptions: Hashable, Sendable, Form.Coded {
        public var appleTermsAndConditions: StripeContracts8.Terminal.OnboardingLinks.Request.Create.LinkOptions.AppleTermsAndConditions?

        public init(appleTermsAndConditions: StripeContracts8.Terminal.OnboardingLinks.Request.Create.LinkOptions.AppleTermsAndConditions? = nil) {
            self.appleTermsAndConditions = appleTermsAndConditions
        }
    }
}

extension StripeContracts8.Terminal.OnboardingLinks.Request.Create {
    public enum LinkType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appleTermsAndConditions = "apple_terms_and_conditions"
    }
}
