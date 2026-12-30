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
public import Stripe_Types_6

extension StripeContracts8.Terminal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeviceAssetVersions: DeviceAssetVersions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts8.Terminal.DeviceAssetVersions.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts8.Terminal.DeviceAssetVersions.Reply.List
            func create(
                _ headers: StripeContracts8.Terminal.DeviceAssetVersions.Request.CreateHeaders,
                _ request: StripeContracts8.Terminal.DeviceAssetVersions.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAssetVersion
            func get(deviceAssetVersion: String, _ query: StripeContracts8.Terminal.DeviceAssetVersions.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAssetVersion
            func update(
                deviceAssetVersion: String,
                _ headers: StripeContracts8.Terminal.DeviceAssetVersions.Request.UpdateHeaders,
                _ request: StripeContracts8.Terminal.DeviceAssetVersions.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAssetVersion
            func archive(
                deviceAssetVersion: String,
                _ headers: StripeContracts8.Terminal.DeviceAssetVersions.Request.ArchiveHeaders,
                _ request: StripeContracts8.Terminal.DeviceAssetVersions.Request.Archive
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAssetVersion
            func unarchive(
                deviceAssetVersion: String,
                _ headers: StripeContracts8.Terminal.DeviceAssetVersions.Request.UnarchiveHeaders,
                _ request: StripeContracts8.Terminal.DeviceAssetVersions.Request.Unarchive
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAssetVersion
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions: HTTP.Interface {}

extension StripeContracts8.Terminal.DeviceAssetVersions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/device_asset_versions"
        HTTP.Query.form(StripeContracts8.Terminal.DeviceAssetVersions.Request.ListQuery.self)
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/device_asset_versions"
        HTTP.Header.record(StripeContracts8.Terminal.DeviceAssetVersions.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeviceAssetVersions.Request.Create.self)
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/device_asset_versions"
        \.deviceAssetVersion
        HTTP.Query.form(StripeContracts8.Terminal.DeviceAssetVersions.Request.GetQuery.self)
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/device_asset_versions"
        \.deviceAssetVersion
        HTTP.Header.record(StripeContracts8.Terminal.DeviceAssetVersions.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeviceAssetVersions.Request.Update.self)
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/device_asset_versions"
        \.deviceAssetVersion
        "archive"
        HTTP.Header.record(StripeContracts8.Terminal.DeviceAssetVersions.Request.ArchiveHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeviceAssetVersions.Request.Archive.self)
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/device_asset_versions"
        \.deviceAssetVersion
        "unarchive"
        HTTP.Header.record(StripeContracts8.Terminal.DeviceAssetVersions.Request.UnarchiveHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeviceAssetVersions.Request.Unarchive.self)
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions {
    public enum Request {}
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var deviceAsset: String
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(deviceAsset: String, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.deviceAsset = deviceAsset
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var compatibleDeviceTypes: [StripeContracts8.Terminal.DeviceAssetVersions.Request.Create.CompatibleDeviceTypes]
        public var deviceAsset: String
        public var file: String
        public var appReview: StripeContracts8.Terminal.DeviceAssetVersions.Request.Create.AppReview?
        public var expand: [String]?

        public init(
            compatibleDeviceTypes: [StripeContracts8.Terminal.DeviceAssetVersions.Request.Create.CompatibleDeviceTypes],
            deviceAsset: String,
            file: String,
            appReview: StripeContracts8.Terminal.DeviceAssetVersions.Request.Create.AppReview? = nil,
            expand: [String]? = nil
        ) {
            self.compatibleDeviceTypes = compatibleDeviceTypes
            self.deviceAsset = deviceAsset
            self.file = file
            self.appReview = appReview
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var appReview: StripeContracts8.Terminal.DeviceAssetVersions.Request.Update.AppReview?
        public var expand: [String]?

        public init(appReview: StripeContracts8.Terminal.DeviceAssetVersions.Request.Update.AppReview? = nil, expand: [String]? = nil) {
            self.appReview = appReview
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request {
    public struct ArchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request {
    @Form(keys: .snake)
    public struct Archive: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request {
    public struct UnarchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request {
    @Form(keys: .snake)
    public struct Unarchive: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions {
    public enum Reply {}
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TerminalDeviceAssetVersion]
        public var hasMore: Bool
        public let object: StripeContracts8.Terminal.DeviceAssetVersions.Reply.List.Object
        public var url: String
        public var nextPageToken: String?

        public init(data: [Stripe.TerminalDeviceAssetVersion], hasMore: Bool, url: String, nextPageToken: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.nextPageToken = nextPageToken
            self.object = .list
        }

        private init(data: [Stripe.TerminalDeviceAssetVersion], hasMore: Bool, object: StripeContracts8.Terminal.DeviceAssetVersions.Reply.List.Object, url: String, nextPageToken: String?) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
            self.nextPageToken = nextPageToken
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request.Create.CompatibleDeviceTypes {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request.Create {
    @Form(keys: .snake)
    public struct AppReview: Hashable, Sendable, Form.Coded {
        public var instructions: Stripe.Change<String>?

        public init(instructions: Stripe.Change<String>? = nil) {
            self.instructions = instructions
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request.Create {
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

extension StripeContracts8.Terminal.DeviceAssetVersions.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request.Update {
    @Form(keys: .snake)
    public struct AppReview: Hashable, Sendable, Form.Coded {
        public var instructions: Stripe.Change<String>?

        public init(instructions: Stripe.Change<String>? = nil) {
            self.instructions = instructions
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request.ArchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request.ArchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request.UnarchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeviceAssetVersions.Request.UnarchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
