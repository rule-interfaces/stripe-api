public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2CoreClaimableSandbox: Hashable, Sendable, JSON.Coded {
        public var channel: Stripe.V2CoreClaimableSandbox.Channel
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2CoreClaimableSandbox.Object
        public var prefill: Stripe.V2CoreClaimableSandbox.Prefill
        public var sandboxDetails: Stripe.V2CoreClaimableSandbox.SandboxDetails
        public var status: Stripe.V2CoreClaimableSandbox.Status
        public var claimedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var onboardingLinkDetails: Stripe.V2CoreClaimableSandbox.OnboardingLinkDetails?
        public var ownerDetails: Stripe.V2CoreClaimableSandbox.OwnerDetails?

        @inline(never)
        public init(
            channel: Stripe.V2CoreClaimableSandbox.Channel,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            prefill: Stripe.V2CoreClaimableSandbox.Prefill,
            sandboxDetails: Stripe.V2CoreClaimableSandbox.SandboxDetails,
            status: Stripe.V2CoreClaimableSandbox.Status,
            claimedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            onboardingLinkDetails: Stripe.V2CoreClaimableSandbox.OnboardingLinkDetails? = nil,
            ownerDetails: Stripe.V2CoreClaimableSandbox.OwnerDetails? = nil
        ) {
            self.channel = channel
            self.created = created
            self.id = id
            self.livemode = livemode
            self.prefill = prefill
            self.sandboxDetails = sandboxDetails
            self.status = status
            self.claimedAt = claimedAt
            self.expiresAt = expiresAt
            self.onboardingLinkDetails = onboardingLinkDetails
            self.ownerDetails = ownerDetails
            self.object = .v2CoreClaimableSandbox
        }

        private init(
            channel: Stripe.V2CoreClaimableSandbox.Channel,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2CoreClaimableSandbox.Object,
            prefill: Stripe.V2CoreClaimableSandbox.Prefill,
            sandboxDetails: Stripe.V2CoreClaimableSandbox.SandboxDetails,
            status: Stripe.V2CoreClaimableSandbox.Status,
            claimedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            onboardingLinkDetails: Stripe.V2CoreClaimableSandbox.OnboardingLinkDetails?,
            ownerDetails: Stripe.V2CoreClaimableSandbox.OwnerDetails?
        ) {
            self.channel = channel
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.prefill = prefill
            self.sandboxDetails = sandboxDetails
            self.status = status
            self.claimedAt = claimedAt
            self.expiresAt = expiresAt
            self.onboardingLinkDetails = onboardingLinkDetails
            self.ownerDetails = ownerDetails
        }
    }
}

extension Stripe.V2CoreClaimableSandbox.Channel {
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

extension Stripe.V2CoreClaimableSandbox.Object {
    public var description: String { rawValue }
}

extension Stripe.V2CoreClaimableSandbox.OwnerDetails.AppInstallStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "installed": .installed
            case "pending_install": .pendingInstall
            case "pending_onboarding": .pendingOnboarding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .installed: "installed"
        case .pendingInstall: "pending_install"
        case .pendingOnboarding: "pending_onboarding"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreClaimableSandbox.OwnerDetails {
    public enum AppInstallStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installed
        case pendingInstall
        case pendingOnboarding
        case other(String)
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretKey: Hashable, Sendable, JSON.Coded {
        public var token: String?

        public init(token: String? = nil) {
            self.token = token
        }
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case other(String)
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secretKey = "secret_key"
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishableKey: Hashable, Sendable, JSON.Coded {
        public var token: String?

        public init(token: String? = nil) {
            self.token = token
        }
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case other(String)
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case publishableKey = "publishable_key"
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretKey: Hashable, Sendable, JSON.Coded {
        public var token: String?

        public init(token: String? = nil) {
            self.token = token
        }
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case other(String)
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secretKey = "secret_key"
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mcp: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var status: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp.Status
        public let type: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp.TypeValue
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var secretKey: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp.SecretKey?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            status: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            secretKey: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp.SecretKey? = nil
        ) {
            self.created = created
            self.id = id
            self.status = status
            self.expiresAt = expiresAt
            self.secretKey = secretKey
            self.type = .secretKey
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            status: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp.Status,
            type: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp.TypeValue,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            secretKey: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp.SecretKey?
        ) {
            self.created = created
            self.id = id
            self.status = status
            self.type = type
            self.expiresAt = expiresAt
            self.secretKey = secretKey
        }
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Publishable: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var status: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable.Status
        public let type: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable.TypeValue
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publishableKey: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable.PublishableKey?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            status: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            publishableKey: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable.PublishableKey? = nil
        ) {
            self.created = created
            self.id = id
            self.status = status
            self.expiresAt = expiresAt
            self.publishableKey = publishableKey
            self.type = .publishableKey
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            status: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable.Status,
            type: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable.TypeValue,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            publishableKey: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable.PublishableKey?
        ) {
            self.created = created
            self.id = id
            self.status = status
            self.type = type
            self.expiresAt = expiresAt
            self.publishableKey = publishableKey
        }
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secret: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var status: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret.Status
        public let type: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret.TypeValue
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var secretKey: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret.SecretKey?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            status: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            secretKey: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret.SecretKey? = nil
        ) {
            self.created = created
            self.id = id
            self.status = status
            self.expiresAt = expiresAt
            self.secretKey = secretKey
            self.type = .secretKey
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            status: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret.Status,
            type: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret.TypeValue,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            secretKey: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret.SecretKey?
        ) {
            self.created = created
            self.id = id
            self.status = status
            self.type = type
            self.expiresAt = expiresAt
            self.secretKey = secretKey
        }
    }
}

extension Stripe.V2CoreClaimableSandbox.SandboxDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeys: Hashable, Sendable, JSON.Coded {
        public var publishable: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable
        public var secret: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret
        public var mcp: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp?

        public init(
            publishable: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Publishable,
            secret: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Secret,
            mcp: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys.Mcp? = nil
        ) {
            self.publishable = publishable
            self.secret = secret
            self.mcp = mcp
        }
    }
}

extension Stripe.V2CoreClaimableSandbox.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "claimed": .claimed
            case "expired": .expired
            case "live": .live
            case "unclaimed": .unclaimed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .claimed: "claimed"
        case .expired: "expired"
        case .live: "live"
        case .unclaimed: "unclaimed"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreClaimableSandbox {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case testing
        case other(String)
    }
}

extension Stripe.V2CoreClaimableSandbox {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2CoreClaimableSandbox = "v2.core.claimable_sandbox"
    }
}

extension Stripe.V2CoreClaimableSandbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnboardingLinkDetails: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var refreshUrl: String
        public var url: String
        public var returnUrl: String?

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, refreshUrl: String, url: String, returnUrl: String? = nil) {
            self.expiresAt = expiresAt
            self.refreshUrl = refreshUrl
            self.url = url
            self.returnUrl = returnUrl
        }
    }
}

extension Stripe.V2CoreClaimableSandbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnerDetails: Hashable, Sendable, JSON.Coded {
        public var account: String?
        public var appInstallStatus: Stripe.V2CoreClaimableSandbox.OwnerDetails.AppInstallStatus?

        public init(account: String? = nil, appInstallStatus: Stripe.V2CoreClaimableSandbox.OwnerDetails.AppInstallStatus? = nil) {
            self.account = account
            self.appInstallStatus = appInstallStatus
        }
    }
}

extension Stripe.V2CoreClaimableSandbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prefill: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var email: String
        public var name: String

        public init(country: String, email: String, name: String) {
            self.country = country
            self.email = email
            self.name = name
        }
    }
}

extension Stripe.V2CoreClaimableSandbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxDetails: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var apiKeys: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys?

        public init(account: String, apiKeys: Stripe.V2CoreClaimableSandbox.SandboxDetails.ApiKeys? = nil) {
            self.account = account
            self.apiKeys = apiKeys
        }
    }
}

extension Stripe.V2CoreClaimableSandbox {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case claimed
        case expired
        case live
        case unclaimed
        case other(String)
    }
}
