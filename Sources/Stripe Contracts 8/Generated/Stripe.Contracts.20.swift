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
    public struct DeviceAssets: DeviceAssets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts8.Terminal.DeviceAssets.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts8.Terminal.DeviceAssets.Reply.List
            func create(
                _ headers: StripeContracts8.Terminal.DeviceAssets.Request.CreateHeaders,
                _ request: StripeContracts8.Terminal.DeviceAssets.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAsset
            func get(deviceAsset: String, _ query: StripeContracts8.Terminal.DeviceAssets.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAsset
            func archive(
                deviceAsset: String,
                _ headers: StripeContracts8.Terminal.DeviceAssets.Request.ArchiveHeaders,
                _ request: StripeContracts8.Terminal.DeviceAssets.Request.Archive
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAsset
            func unarchive(
                deviceAsset: String,
                _ headers: StripeContracts8.Terminal.DeviceAssets.Request.UnarchiveHeaders,
                _ request: StripeContracts8.Terminal.DeviceAssets.Request.Unarchive
            ) async throws(Stripe.Failure) -> Stripe.TerminalDeviceAsset
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets: HTTP.Interface {}

extension StripeContracts8.Terminal.DeviceAssets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/device_assets"
        HTTP.Query.form(StripeContracts8.Terminal.DeviceAssets.Request.ListQuery.self)
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/device_assets"
        HTTP.Header.record(StripeContracts8.Terminal.DeviceAssets.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeviceAssets.Request.Create.self)
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/terminal/device_assets"
        \.deviceAsset
        HTTP.Query.form(StripeContracts8.Terminal.DeviceAssets.Request.GetQuery.self)
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/device_assets"
        \.deviceAsset
        "archive"
        HTTP.Header.record(StripeContracts8.Terminal.DeviceAssets.Request.ArchiveHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeviceAssets.Request.Archive.self)
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/terminal/device_assets"
        \.deviceAsset
        "unarchive"
        HTTP.Header.record(StripeContracts8.Terminal.DeviceAssets.Request.UnarchiveHeaders.self)
        HTTP.Body.form(StripeContracts8.Terminal.DeviceAssets.Request.Unarchive.self)
    }
}

extension StripeContracts8.Terminal.DeviceAssets {
    public enum Request {}
}

extension StripeContracts8.Terminal.DeviceAssets.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var type: String?

        public init(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil, type: String? = nil) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.type = type
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var name: String
        public let type: StripeContracts8.Terminal.DeviceAssets.Request.Create.TypeValue
        public var androidApk: StripeContracts8.Terminal.DeviceAssets.Request.Create.AndroidApk?
        public var expand: [String]?

        public init(name: String, androidApk: StripeContracts8.Terminal.DeviceAssets.Request.Create.AndroidApk? = nil, expand: [String]? = nil) {
            self.name = name
            self.androidApk = androidApk
            self.expand = expand
            self.type = .androidApk
        }

        private init(
            name: String,
            type: StripeContracts8.Terminal.DeviceAssets.Request.Create.TypeValue,
            androidApk: StripeContracts8.Terminal.DeviceAssets.Request.Create.AndroidApk?,
            expand: [String]?
        ) {
            self.name = name
            self.type = type
            self.androidApk = androidApk
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Request {
    public struct ArchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Request {
    @Form(keys: .snake)
    public struct Archive: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Request {
    public struct UnarchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Request {
    @Form(keys: .snake)
    public struct Unarchive: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets {
    public enum Reply {}
}

extension StripeContracts8.Terminal.DeviceAssets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TerminalDeviceAsset]
        public var hasMore: Bool
        public let object: StripeContracts8.Terminal.DeviceAssets.Reply.List.Object
        public var url: String
        public var nextPageToken: String?

        public init(data: [Stripe.TerminalDeviceAsset], hasMore: Bool, url: String, nextPageToken: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.nextPageToken = nextPageToken
            self.object = .list
        }

        private init(data: [Stripe.TerminalDeviceAsset], hasMore: Bool, object: StripeContracts8.Terminal.DeviceAssets.Reply.List.Object, url: String, nextPageToken: String?) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
            self.nextPageToken = nextPageToken
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.DeviceAssets.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeviceAssets.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts8.Terminal.DeviceAssets.Request.Create {
    @Form(keys: .snake)
    public struct AndroidApk: Hashable, Sendable, Form.Coded {
        public var packageName: String

        public init(packageName: String) {
            self.packageName = packageName
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case androidApk = "android_apk"
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Request.ArchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeviceAssets.Request.ArchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Terminal.DeviceAssets.Request.UnarchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Terminal.DeviceAssets.Request.UnarchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
