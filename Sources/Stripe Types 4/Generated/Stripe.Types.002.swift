public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsInstall: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var app: String
        public var approvalRequired: Bool
        public var channel: Stripe.AppsInstall.Channel
        public var contentSecurityPolicyGranted: Stripe.AppServiceResourceInstallContentSecurityPolicy
        public var contentSecurityPolicyPending: Stripe.AppServiceResourceInstallContentSecurityPolicy
        public var created: Int64
        public var endpointsGranted: [String]
        public var endpointsPending: [String]
        public var id: String
        public var livemode: Bool
        public let object: Stripe.AppsInstall.Object
        public var permissionsGranted: [String]
        public var permissionsPending: [String]
        public var status: Stripe.AppsInstall.Status
        public var authCode: String?
        public var createdBy: String?

        public init(
            account: String,
            app: String,
            approvalRequired: Bool,
            channel: Stripe.AppsInstall.Channel,
            contentSecurityPolicyGranted: Stripe.AppServiceResourceInstallContentSecurityPolicy,
            contentSecurityPolicyPending: Stripe.AppServiceResourceInstallContentSecurityPolicy,
            created: Int64,
            endpointsGranted: [String],
            endpointsPending: [String],
            id: String,
            livemode: Bool,
            permissionsGranted: [String],
            permissionsPending: [String],
            status: Stripe.AppsInstall.Status,
            authCode: String? = nil,
            createdBy: String? = nil
        ) {
            self.account = account
            self.app = app
            self.approvalRequired = approvalRequired
            self.channel = channel
            self.contentSecurityPolicyGranted = contentSecurityPolicyGranted
            self.contentSecurityPolicyPending = contentSecurityPolicyPending
            self.created = created
            self.endpointsGranted = endpointsGranted
            self.endpointsPending = endpointsPending
            self.id = id
            self.livemode = livemode
            self.permissionsGranted = permissionsGranted
            self.permissionsPending = permissionsPending
            self.status = status
            self.authCode = authCode
            self.createdBy = createdBy
            self.object = .appsInstall
        }

        private init(
            account: String,
            app: String,
            approvalRequired: Bool,
            channel: Stripe.AppsInstall.Channel,
            contentSecurityPolicyGranted: Stripe.AppServiceResourceInstallContentSecurityPolicy,
            contentSecurityPolicyPending: Stripe.AppServiceResourceInstallContentSecurityPolicy,
            created: Int64,
            endpointsGranted: [String],
            endpointsPending: [String],
            id: String,
            livemode: Bool,
            object: Stripe.AppsInstall.Object,
            permissionsGranted: [String],
            permissionsPending: [String],
            status: Stripe.AppsInstall.Status,
            authCode: String?,
            createdBy: String?
        ) {
            self.account = account
            self.app = app
            self.approvalRequired = approvalRequired
            self.channel = channel
            self.contentSecurityPolicyGranted = contentSecurityPolicyGranted
            self.contentSecurityPolicyPending = contentSecurityPolicyPending
            self.created = created
            self.endpointsGranted = endpointsGranted
            self.endpointsPending = endpointsPending
            self.id = id
            self.livemode = livemode
            self.object = object
            self.permissionsGranted = permissionsGranted
            self.permissionsPending = permissionsPending
            self.status = status
            self.authCode = authCode
            self.createdBy = createdBy
        }
    }
}

extension Stripe.AppsInstall.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "private_live": .privateLive
            case "private_test": .privateTest
            case "public": .`public`
            case "review": .review
            case "testing": .testing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .privateLive: "private_live"
        case .privateTest: "private_test"
        case .`public`: "public"
        case .review: "review"
        case .testing: "testing"
        case .other(let value): value
        }
    }
}

extension Stripe.AppsInstall.Object {
    public var description: String { rawValue }
}

extension Stripe.AppsInstall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "install_failed": .installFailed
            case "installed": .installed
            case "installing": .installing
            case "uninstall_failed": .uninstallFailed
            case "uninstalling": .uninstalling
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .installFailed: "install_failed"
        case .installed: "installed"
        case .installing: "installing"
        case .uninstallFailed: "uninstall_failed"
        case .uninstalling: "uninstalling"
        case .other(let value): value
        }
    }
}

extension Stripe.AppsInstall {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case privateLive
        case privateTest
        case `public`
        case review
        case testing
        case other(String)
    }
}

extension Stripe.AppsInstall {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appsInstall = "apps.install"
    }
}

extension Stripe.AppsInstall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installFailed
        case installed
        case installing
        case uninstallFailed
        case uninstalling
        case other(String)
    }
}
