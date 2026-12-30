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

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FileLinks: FileLinks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts4.FileLinks.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.FileLinks.Reply.List
            func create(_ headers: StripeContracts4.FileLinks.Request.CreateHeaders, _ request: StripeContracts4.FileLinks.Request.Create) async throws(Stripe.Failure) -> Stripe.FileLink
            func get(link: String, _ query: StripeContracts4.FileLinks.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.FileLink
            func update(link: String, _ headers: StripeContracts4.FileLinks.Request.UpdateHeaders, _ request: StripeContracts4.FileLinks.Request.Update) async throws(Stripe.Failure) -> Stripe.FileLink
        }
    }
}

extension StripeContracts4.FileLinks: HTTP.Interface {}

extension StripeContracts4.FileLinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/file_links"
        HTTP.Query.form(StripeContracts4.FileLinks.Request.ListQuery.self)
    }
}

extension StripeContracts4.FileLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/file_links"
        HTTP.Header.record(StripeContracts4.FileLinks.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts4.FileLinks.Request.Create.self)
    }
}

extension StripeContracts4.FileLinks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/file_links"
        \.link
        HTTP.Query.form(StripeContracts4.FileLinks.Request.GetQuery.self)
    }
}

extension StripeContracts4.FileLinks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/file_links"
        \.link
        HTTP.Header.record(StripeContracts4.FileLinks.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts4.FileLinks.Request.Update.self)
    }
}

extension StripeContracts4.FileLinks {
    public enum Request {}
}

extension StripeContracts4.FileLinks.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts4.FileLinks.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var expired: Bool?
        public var file: String?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            created: StripeContracts4.FileLinks.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            expired: Bool? = nil,
            file: String? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.expired = expired
            self.file = file
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts4.FileLinks.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FileLinks.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var file: String
        public var expand: [String]?
        public var expiresAt: Int64?
        public var metadata: Stripe.Change<[String: String]>?

        public init(file: String, expand: [String]? = nil, expiresAt: Int64? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.file = file
            self.expand = expand
            self.expiresAt = expiresAt
            self.metadata = metadata
        }
    }
}

extension StripeContracts4.FileLinks.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.FileLinks.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FileLinks.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var expiresAt: Stripe.Change<StripeContracts4.FileLinks.Request.Update.ExpiresAt>?
        public var metadata: Stripe.Change<[String: String]>?

        public init(expand: [String]? = nil, expiresAt: Stripe.Change<StripeContracts4.FileLinks.Request.Update.ExpiresAt>? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.expand = expand
            self.expiresAt = expiresAt
            self.metadata = metadata
        }
    }
}

extension StripeContracts4.FileLinks {
    public enum Reply {}
}

extension StripeContracts4.FileLinks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.FileLink]
        public var hasMore: Bool
        public let object: StripeContracts4.FileLinks.Reply.List.Object
        public var url: String

        public init(data: [Stripe.FileLink], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.FileLink], hasMore: Bool, object: StripeContracts4.FileLinks.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.FileLinks.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts4.FileLinks.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts4.FileLinks.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts4.FileLinks.Request.ListQuery.Created {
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

extension StripeContracts4.FileLinks.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts4.FileLinks.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts4.FileLinks.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.FileLinks.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts4.FileLinks.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.FileLinks.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FileLinks.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.FileLinks.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FileLinks.Request.Update.ExpiresAt {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .now(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .now(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts4.FileLinks.Request.Update {
    public indirect enum ExpiresAt: Hashable, Sendable, Form.Coded {
        case now(String)
        case integer(Int64)
        case other(String)
    }
}
