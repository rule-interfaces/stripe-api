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

extension StripeContracts2.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Installs: Installs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts2.Apps.Installs.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.Apps.Installs.Reply.List
            func create(_ headers: StripeContracts2.Apps.Installs.Request.CreateHeaders, _ request: StripeContracts2.Apps.Installs.Request.Create) async throws(Stripe.Failure) -> Stripe.AppsInstall
            func get(id: String, _ query: StripeContracts2.Apps.Installs.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.AppsInstall
            func update(
                id: String,
                _ headers: StripeContracts2.Apps.Installs.Request.UpdateHeaders,
                _ request: StripeContracts2.Apps.Installs.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.AppsInstall
            func uninstall(
                id: String,
                _ headers: StripeContracts2.Apps.Installs.Request.UninstallHeaders,
                _ request: StripeContracts2.Apps.Installs.Request.Uninstall
            ) async throws(Stripe.Failure) -> Stripe.AppsInstall
        }
    }
}

extension StripeContracts2.Apps.Installs: HTTP.Interface {}

extension StripeContracts2.Apps.Installs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/apps/installs"
        HTTP.Query.form(StripeContracts2.Apps.Installs.Request.ListQuery.self)
    }
}

extension StripeContracts2.Apps.Installs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/apps/installs"
        HTTP.Header.record(StripeContracts2.Apps.Installs.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.Apps.Installs.Request.Create.self)
    }
}

extension StripeContracts2.Apps.Installs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/apps/installs"
        \.id
        HTTP.Query.form(StripeContracts2.Apps.Installs.Request.GetQuery.self)
    }
}

extension StripeContracts2.Apps.Installs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/apps/installs"
        \.id
        HTTP.Header.record(StripeContracts2.Apps.Installs.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts2.Apps.Installs.Request.Update.self)
    }
}

extension StripeContracts2.Apps.Installs.Uninstall: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/apps/installs"
        \.id
        "uninstall"
        HTTP.Header.record(StripeContracts2.Apps.Installs.Request.UninstallHeaders.self)
        HTTP.Body.form(StripeContracts2.Apps.Installs.Request.Uninstall.self)
    }
}

extension StripeContracts2.Apps.Installs {
    public enum Request {}
}

extension StripeContracts2.Apps.Installs.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var account: String?
        public var app: String?
        public var approvalRequired: Bool?
        public var channel: StripeContracts2.Apps.Installs.Request.ListQuery.Channel?
        public var created: StripeContracts2.Apps.Installs.Request.ListQuery.Created?
        public var createdBy: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts2.Apps.Installs.Request.ListQuery.Status?

        public init(
            account: String? = nil,
            app: String? = nil,
            approvalRequired: Bool? = nil,
            channel: StripeContracts2.Apps.Installs.Request.ListQuery.Channel? = nil,
            created: StripeContracts2.Apps.Installs.Request.ListQuery.Created? = nil,
            createdBy: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts2.Apps.Installs.Request.ListQuery.Status? = nil
        ) {
            self.account = account
            self.app = app
            self.approvalRequired = approvalRequired
            self.channel = channel
            self.created = created
            self.createdBy = createdBy
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts2.Apps.Installs.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Apps.Installs.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var app: String
        public var channel: StripeContracts2.Apps.Installs.Request.Create.Channel?
        public var codeChallenge: String?
        public var codeChallengeMethod: String?
        public var expand: [String]?

        public init(app: String, channel: StripeContracts2.Apps.Installs.Request.Create.Channel? = nil, codeChallenge: String? = nil, codeChallengeMethod: String? = nil, expand: [String]? = nil) {
            self.app = app
            self.channel = channel
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.expand = expand
        }
    }
}

extension StripeContracts2.Apps.Installs.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Apps.Installs.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Apps.Installs.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Apps.Installs.Request {
    public struct UninstallHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Apps.Installs.Request {
    @Form(keys: .snake)
    public struct Uninstall: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Apps.Installs {
    public enum Reply {}
}

extension StripeContracts2.Apps.Installs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.AppsInstall]
        public var hasMore: Bool
        public let object: StripeContracts2.Apps.Installs.Reply.List.Object
        public var url: String

        public init(data: [Stripe.AppsInstall], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.AppsInstall], hasMore: Bool, object: StripeContracts2.Apps.Installs.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.Apps.Installs.Request.ListQuery.Channel {
    public var description: String { rawValue }
}

extension StripeContracts2.Apps.Installs.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts2.Apps.Installs.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts2.Apps.Installs.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts2.Apps.Installs.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts2.Apps.Installs.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts2.Apps.Installs.Request.ListQuery {
    public enum Channel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case privateLive = "private_live"
        case privateTest = "private_test"
        case `public`
        case testing
    }
}

extension StripeContracts2.Apps.Installs.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts2.Apps.Installs.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts2.Apps.Installs.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case installFailed = "install_failed"
        case installed
        case installing
        case uninstallFailed = "uninstall_failed"
        case uninstalling
    }
}

extension StripeContracts2.Apps.Installs.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.Apps.Installs.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts2.Apps.Installs.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Apps.Installs.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Apps.Installs.Request.Create.Channel {
    public var description: String { rawValue }
}

extension StripeContracts2.Apps.Installs.Request.Create {
    public enum Channel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case privateLive = "private_live"
        case privateTest = "private_test"
        case `public`
        case testing
    }
}

extension StripeContracts2.Apps.Installs.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Apps.Installs.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Apps.Installs.Request.UninstallHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Apps.Installs.Request.UninstallHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
