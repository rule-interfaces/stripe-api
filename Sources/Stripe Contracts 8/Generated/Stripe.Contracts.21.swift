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
public import Stripe_Types_1
public import Stripe_Types_6

extension StripeContracts8.Terminal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeviceDeployGroups: DeviceDeployGroups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts8.Terminal.DeviceDeployGroups.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts8.Terminal.DeviceDeployGroups.Reply.List
            func create(
                _ headers: StripeContracts8.Terminal.DeviceDeployGroups.Request.CreateHeaders,
                _ request: StripeContracts8.Terminal.DeviceDeployGroups.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceDeployGroup
            func get(deviceDeployGroup: String, _ query: StripeContracts8.Terminal.DeviceDeployGroups.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TerminalDeviceDeployGroup
            func update(
                deviceDeployGroup: String,
                _ headers: StripeContracts8.Terminal.DeviceDeployGroups.Request.UpdateHeaders,
                _ request: StripeContracts8.Terminal.DeviceDeployGroups.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceDeployGroup
            func delete(deviceDeployGroup: String) async throws(Stripe.Failure) -> Stripe.DeletedTerminalDeviceDeployGroup
        }
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups: HTTP.Interface {}

extension StripeContracts8.Terminal.DeviceDeployGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/device_deploy_groups"
        HTTP.Query.form(StripeContracts8.Terminal.DeviceDeployGroups.Request.ListQuery.self)
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/device_deploy_groups"
        HTTP.Header.record(StripeContracts8.Terminal.DeviceDeployGroups.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeviceDeployGroups.Request.Create.self)
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/device_deploy_groups"
        \.deviceDeployGroup
        HTTP.Query.form(StripeContracts8.Terminal.DeviceDeployGroups.Request.GetQuery.self)
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/device_deploy_groups"
        \.deviceDeployGroup
        HTTP.Header.record(StripeContracts8.Terminal.DeviceDeployGroups.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeviceDeployGroups.Request.Update.self)
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/terminal/device_deploy_groups"
        \.deviceDeployGroup
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups {
    public enum Request {}
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var deviceType: StripeContracts8.Terminal.DeviceDeployGroups.Request.ListQuery.DeviceType?
        public var endingBefore: String?
        public var expand: [String]?
        public var isDefault: Bool?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            deviceType: StripeContracts8.Terminal.DeviceDeployGroups.Request.ListQuery.DeviceType? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            isDefault: Bool? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.deviceType = deviceType
            self.endingBefore = endingBefore
            self.expand = expand
            self.isDefault = isDefault
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var compatibleDeviceTypes: [StripeContracts8.Terminal.DeviceDeployGroups.Request.Create.CompatibleDeviceTypes]
        public var name: String
        public var expand: [String]?
        public var isDefault: Bool?

        public init(compatibleDeviceTypes: [StripeContracts8.Terminal.DeviceDeployGroups.Request.Create.CompatibleDeviceTypes], name: String, expand: [String]? = nil, isDefault: Bool? = nil) {
            self.compatibleDeviceTypes = compatibleDeviceTypes
            self.name = name
            self.expand = expand
            self.isDefault = isDefault
        }
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var compatibleDeviceTypes: [StripeContracts8.Terminal.DeviceDeployGroups.Request.Update.CompatibleDeviceTypes]?
        public var expand: [String]?
        public var name: String?

        public init(compatibleDeviceTypes: [StripeContracts8.Terminal.DeviceDeployGroups.Request.Update.CompatibleDeviceTypes]? = nil, expand: [String]? = nil, name: String? = nil) {
            self.compatibleDeviceTypes = compatibleDeviceTypes
            self.expand = expand
            self.name = name
        }
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups {
    public enum Reply {}
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TerminalDeviceDeployGroup]
        public var hasMore: Bool
        public let object: StripeContracts8.Terminal.DeviceDeployGroups.Reply.List.Object
        public var url: String
        public var nextPageToken: String?

        public init(data: [Stripe.TerminalDeviceDeployGroup], hasMore: Bool, url: String, nextPageToken: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.nextPageToken = nextPageToken
            self.object = .list
        }

        private init(data: [Stripe.TerminalDeviceDeployGroup], hasMore: Bool, object: StripeContracts8.Terminal.DeviceDeployGroups.Reply.List.Object, url: String, nextPageToken: String?) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
            self.nextPageToken = nextPageToken
        }
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request.ListQuery.DeviceType {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request.ListQuery {
    public enum DeviceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case stripeS700 = "stripe_s700"
        case stripeS700Devkit = "stripe_s700_devkit"
        case stripeS710 = "stripe_s710"
        case stripeS710Devkit = "stripe_s710_devkit"
        case stripeT600 = "stripe_t600"
        case stripeT600Devkit = "stripe_t600_devkit"
        case verifoneUx700 = "verifone_ux700"
        case verifoneUx700Devkit = "verifone_ux700_devkit"
        case verifoneV660p = "verifone_v660p"
        case verifoneV660pDevkit = "verifone_v660p_devkit"
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request.Create.CompatibleDeviceTypes {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request.Create {
    public enum CompatibleDeviceTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case stripeS700 = "stripe_s700"
        case stripeS700Devkit = "stripe_s700_devkit"
        case stripeS710 = "stripe_s710"
        case stripeS710Devkit = "stripe_s710_devkit"
        case stripeT600 = "stripe_t600"
        case stripeT600Devkit = "stripe_t600_devkit"
        case verifoneUx700 = "verifone_ux700"
        case verifoneUx700Devkit = "verifone_ux700_devkit"
        case verifoneV660p = "verifone_v660p"
        case verifoneV660pDevkit = "verifone_v660p_devkit"
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request.Update.CompatibleDeviceTypes {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.DeviceDeployGroups.Request.Update {
    public enum CompatibleDeviceTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case stripeS700 = "stripe_s700"
        case stripeS700Devkit = "stripe_s700_devkit"
        case stripeS710 = "stripe_s710"
        case stripeS710Devkit = "stripe_s710_devkit"
        case stripeT600 = "stripe_t600"
        case stripeT600Devkit = "stripe_t600_devkit"
        case verifoneUx700 = "verifone_ux700"
        case verifoneUx700Devkit = "verifone_ux700_devkit"
        case verifoneV660p = "verifone_v660p"
        case verifoneV660pDevkit = "verifone_v660p_devkit"
    }
}
