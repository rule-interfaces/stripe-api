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
public import Stripe_Types_5

extension StripeContracts8.Terminal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeployPlans: DeployPlans.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts8.Terminal.DeployPlans.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts8.Terminal.DeployPlans.Reply.List
            func create(
                _ headers: StripeContracts8.Terminal.DeployPlans.Request.CreateHeaders,
                _ request: StripeContracts8.Terminal.DeployPlans.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeployPlan
            func get(deployPlan: String, _ query: StripeContracts8.Terminal.DeployPlans.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TerminalDeployPlan
            func activate(
                deployPlan: String,
                _ headers: StripeContracts8.Terminal.DeployPlans.Request.ActivateHeaders,
                _ request: StripeContracts8.Terminal.DeployPlans.Request.Activate
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeployPlan
            func advance(
                deployPlan: String,
                _ headers: StripeContracts8.Terminal.DeployPlans.Request.AdvanceHeaders,
                _ request: StripeContracts8.Terminal.DeployPlans.Request.Advance
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeployPlan
            func pause(
                deployPlan: String,
                _ headers: StripeContracts8.Terminal.DeployPlans.Request.PauseHeaders,
                _ request: StripeContracts8.Terminal.DeployPlans.Request.Pause
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeployPlan
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans: HTTP.Interface {}

extension StripeContracts8.Terminal.DeployPlans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/deploy_plans"
        HTTP.Query.form(StripeContracts8.Terminal.DeployPlans.Request.ListQuery.self)
    }
}

extension StripeContracts8.Terminal.DeployPlans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/deploy_plans"
        HTTP.Header.record(StripeContracts8.Terminal.DeployPlans.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeployPlans.Request.Create.self)
    }
}

extension StripeContracts8.Terminal.DeployPlans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/deploy_plans"
        \.deployPlan
        HTTP.Query.form(StripeContracts8.Terminal.DeployPlans.Request.GetQuery.self)
    }
}

extension StripeContracts8.Terminal.DeployPlans.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/deploy_plans"
        \.deployPlan
        "activate"
        HTTP.Header.record(StripeContracts8.Terminal.DeployPlans.Request.ActivateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeployPlans.Request.Activate.self)
    }
}

extension StripeContracts8.Terminal.DeployPlans.Advance: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/deploy_plans"
        \.deployPlan
        "advance"
        HTTP.Header.record(StripeContracts8.Terminal.DeployPlans.Request.AdvanceHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeployPlans.Request.Advance.self)
    }
}

extension StripeContracts8.Terminal.DeployPlans.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/deploy_plans"
        \.deployPlan
        "pause"
        HTTP.Header.record(StripeContracts8.Terminal.DeployPlans.Request.PauseHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeployPlans.Request.Pause.self)
    }
}

extension StripeContracts8.Terminal.DeployPlans {
    public enum Request {}
}

extension StripeContracts8.Terminal.DeployPlans.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var deviceDeployGroup: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: [StripeContracts8.Terminal.DeployPlans.Request.ListQuery.Status]?

        public init(
            deviceDeployGroup: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: [StripeContracts8.Terminal.DeployPlans.Request.ListQuery.Status]? = nil
        ) {
            self.deviceDeployGroup = deviceDeployGroup
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var deviceDeployGroup: String
        public var mandatoryUpdateConfiguration: StripeContracts8.Terminal.DeployPlans.Request.Create.MandatoryUpdateConfiguration
        public var description: String?
        public var deviceAssetVersionsToInstall: [String]?
        public var deviceAssetsToUninstall: [String]?
        public var expand: [String]?
        public var name: String?
        public var preferredDeviceAssets: StripeContracts8.Terminal.DeployPlans.Request.Create.PreferredDeviceAssets?
        public var rolloutPercentages: [Int64]?

        public init(
            deviceDeployGroup: String,
            mandatoryUpdateConfiguration: StripeContracts8.Terminal.DeployPlans.Request.Create.MandatoryUpdateConfiguration,
            description: String? = nil,
            deviceAssetVersionsToInstall: [String]? = nil,
            deviceAssetsToUninstall: [String]? = nil,
            expand: [String]? = nil,
            name: String? = nil,
            preferredDeviceAssets: StripeContracts8.Terminal.DeployPlans.Request.Create.PreferredDeviceAssets? = nil,
            rolloutPercentages: [Int64]? = nil
        ) {
            self.deviceDeployGroup = deviceDeployGroup
            self.mandatoryUpdateConfiguration = mandatoryUpdateConfiguration
            self.description = description
            self.deviceAssetVersionsToInstall = deviceAssetVersionsToInstall
            self.deviceAssetsToUninstall = deviceAssetsToUninstall
            self.expand = expand
            self.name = name
            self.preferredDeviceAssets = preferredDeviceAssets
            self.rolloutPercentages = rolloutPercentages
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request {
    public struct ActivateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request {
    @Form(keys: .snake)
    public struct Activate: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request {
    public struct AdvanceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request {
    @Form(keys: .snake)
    public struct Advance: Hashable, Sendable, Form.Coded {
        public var targetRolloutPercentage: Int64
        public var expand: [String]?

        public init(targetRolloutPercentage: Int64, expand: [String]? = nil) {
            self.targetRolloutPercentage = targetRolloutPercentage
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request {
    public struct PauseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request {
    @Form(keys: .snake)
    public struct Pause: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans {
    public enum Reply {}
}

extension StripeContracts8.Terminal.DeployPlans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TerminalDeployPlan]
        public var hasMore: Bool
        public let object: StripeContracts8.Terminal.DeployPlans.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TerminalDeployPlan], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TerminalDeployPlan], hasMore: Bool, object: StripeContracts8.Terminal.DeployPlans.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.DeployPlans.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case canceled
        case completed
        case paused
        case submitted
    }
}

extension StripeContracts8.Terminal.DeployPlans.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.DeployPlans.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeployPlans.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request.Create.MandatoryUpdateConfiguration.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.DeployPlans.Request.Create.MandatoryUpdateConfiguration {
    @Form(keys: .snake)
    public struct Deferred: Hashable, Sendable, Form.Coded {
        public var mandatoryAt: Int64

        public init(mandatoryAt: Int64) {
            self.mandatoryAt = mandatoryAt
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request.Create.MandatoryUpdateConfiguration {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case deferred
        case immediate
        case never
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request.Create.PreferredDeviceAssets {
    @Form(keys: .snake)
    public struct AndroidApk: Hashable, Sendable, Form.Coded {
        public var defaultLaunchApp: String?

        public init(defaultLaunchApp: String? = nil) {
            self.defaultLaunchApp = defaultLaunchApp
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request.Create {
    @Form(keys: .snake)
    public struct MandatoryUpdateConfiguration: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts8.Terminal.DeployPlans.Request.Create.MandatoryUpdateConfiguration.TypeValue
        public var deferred: StripeContracts8.Terminal.DeployPlans.Request.Create.MandatoryUpdateConfiguration.Deferred?
        public var immediate: [String: String]?
        public var never: [String: String]?

        public init(
            type: StripeContracts8.Terminal.DeployPlans.Request.Create.MandatoryUpdateConfiguration.TypeValue,
            deferred: StripeContracts8.Terminal.DeployPlans.Request.Create.MandatoryUpdateConfiguration.Deferred? = nil,
            immediate: [String: String]? = nil,
            never: [String: String]? = nil
        ) {
            self.type = type
            self.deferred = deferred
            self.immediate = immediate
            self.never = never
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request.Create {
    @Form(keys: .snake)
    public struct PreferredDeviceAssets: Hashable, Sendable, Form.Coded {
        public var androidApk: StripeContracts8.Terminal.DeployPlans.Request.Create.PreferredDeviceAssets.AndroidApk

        public init(androidApk: StripeContracts8.Terminal.DeployPlans.Request.Create.PreferredDeviceAssets.AndroidApk) {
            self.androidApk = androidApk
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request.ActivateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeployPlans.Request.ActivateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request.AdvanceHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeployPlans.Request.AdvanceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeployPlans.Request.PauseHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeployPlans.Request.PauseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
