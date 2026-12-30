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
public import Stripe_Types_5

extension StripeContracts6.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ValueLists: ValueLists.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts6.Radar.ValueLists.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.Radar.ValueLists.Reply.List
            func create(
                _ headers: StripeContracts6.Radar.ValueLists.Request.CreateHeaders,
                _ request: StripeContracts6.Radar.ValueLists.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.RadarValueList
            func get(valueList: String, _ query: StripeContracts6.Radar.ValueLists.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.RadarValueList
            func update(
                valueList: String,
                _ headers: StripeContracts6.Radar.ValueLists.Request.UpdateHeaders,
                _ request: StripeContracts6.Radar.ValueLists.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.RadarValueList
            func delete(valueList: String) async throws(Stripe.Failure) -> Stripe.DeletedRadarValueList
        }
    }
}

extension StripeContracts6.Radar.ValueLists: HTTP.Interface {}

extension StripeContracts6.Radar.ValueLists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/radar/value_lists"
        HTTP.Query.form(StripeContracts6.Radar.ValueLists.Request.ListQuery.self)
    }
}

extension StripeContracts6.Radar.ValueLists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/radar/value_lists"
        HTTP.Header.record(StripeContracts6.Radar.ValueLists.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.Radar.ValueLists.Request.Create.self)
    }
}

extension StripeContracts6.Radar.ValueLists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/radar/value_lists"
        \.valueList
        HTTP.Query.form(StripeContracts6.Radar.ValueLists.Request.GetQuery.self)
    }
}

extension StripeContracts6.Radar.ValueLists.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/radar/value_lists"
        \.valueList
        HTTP.Header.record(StripeContracts6.Radar.ValueLists.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts6.Radar.ValueLists.Request.Update.self)
    }
}

extension StripeContracts6.Radar.ValueLists.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/radar/value_lists"
        \.valueList
    }
}

extension StripeContracts6.Radar.ValueLists {
    public enum Request {}
}

extension StripeContracts6.Radar.ValueLists.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var alias: String?
        public var contains: String?
        public var created: StripeContracts6.Radar.ValueLists.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            alias: String? = nil,
            contains: String? = nil,
            created: StripeContracts6.Radar.ValueLists.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.alias = alias
            self.contains = contains
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts6.Radar.ValueLists.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Radar.ValueLists.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var alias: String
        public var name: String
        public var expand: [String]?
        public var itemType: StripeContracts6.Radar.ValueLists.Request.Create.ItemType?
        public var metadata: [String: String]?

        public init(alias: String, name: String, expand: [String]? = nil, itemType: StripeContracts6.Radar.ValueLists.Request.Create.ItemType? = nil, metadata: [String: String]? = nil) {
            self.alias = alias
            self.name = name
            self.expand = expand
            self.itemType = itemType
            self.metadata = metadata
        }
    }
}

extension StripeContracts6.Radar.ValueLists.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.Radar.ValueLists.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Radar.ValueLists.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var alias: String?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var name: String?

        public init(alias: String? = nil, expand: [String]? = nil, metadata: [String: String]? = nil, name: String? = nil) {
            self.alias = alias
            self.expand = expand
            self.metadata = metadata
            self.name = name
        }
    }
}

extension StripeContracts6.Radar.ValueLists {
    public enum Reply {}
}

extension StripeContracts6.Radar.ValueLists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.RadarValueList]
        public var hasMore: Bool
        public let object: StripeContracts6.Radar.ValueLists.Reply.List.Object
        public var url: String

        public init(data: [Stripe.RadarValueList], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.RadarValueList], hasMore: Bool, object: StripeContracts6.Radar.ValueLists.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.Radar.ValueLists.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts6.Radar.ValueLists.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts6.Radar.ValueLists.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts6.Radar.ValueLists.Request.ListQuery.Created {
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

extension StripeContracts6.Radar.ValueLists.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts6.Radar.ValueLists.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts6.Radar.ValueLists.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.Radar.ValueLists.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.Radar.ValueLists.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Radar.ValueLists.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Radar.ValueLists.Request.Create.ItemType {
    public var description: String { rawValue }
}

extension StripeContracts6.Radar.ValueLists.Request.Create {
    public enum ItemType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case cardBin = "card_bin"
        case cardFingerprint = "card_fingerprint"
        case caseSensitiveString = "case_sensitive_string"
        case country
        case cryptoFingerprint = "crypto_fingerprint"
        case customerId = "customer_id"
        case email
        case ipAddress = "ip_address"
        case sepaDebitFingerprint = "sepa_debit_fingerprint"
        case string
        case usBankAccountFingerprint = "us_bank_account_fingerprint"
    }
}

extension StripeContracts6.Radar.ValueLists.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Radar.ValueLists.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
