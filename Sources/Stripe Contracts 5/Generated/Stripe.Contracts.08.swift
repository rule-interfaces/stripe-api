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

extension StripeContracts5.Issuing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts5.Issuing.Tokens.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts5.Issuing.Tokens.Reply.List
            func get(token: String, _ query: StripeContracts5.Issuing.Tokens.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.IssuingToken
            func update(
                token: String,
                _ headers: StripeContracts5.Issuing.Tokens.Request.UpdateHeaders,
                _ request: StripeContracts5.Issuing.Tokens.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.IssuingToken
        }
    }
}

extension StripeContracts5.Issuing.Tokens: HTTP.Interface {}

extension StripeContracts5.Issuing.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/issuing/tokens"
        HTTP.Query.form(StripeContracts5.Issuing.Tokens.Request.ListQuery.self)
    }
}

extension StripeContracts5.Issuing.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/issuing/tokens"
        \.token
        HTTP.Query.form(StripeContracts5.Issuing.Tokens.Request.GetQuery.self)
    }
}

extension StripeContracts5.Issuing.Tokens.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/issuing/tokens"
        \.token
        HTTP.Header.record(StripeContracts5.Issuing.Tokens.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts5.Issuing.Tokens.Request.Update.self)
    }
}

extension StripeContracts5.Issuing.Tokens {
    public enum Request {}
}

extension StripeContracts5.Issuing.Tokens.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var card: String
        public var created: StripeContracts5.Issuing.Tokens.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts5.Issuing.Tokens.Request.ListQuery.Status?

        public init(
            card: String,
            created: StripeContracts5.Issuing.Tokens.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts5.Issuing.Tokens.Request.ListQuery.Status? = nil
        ) {
            self.card = card
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts5.Issuing.Tokens.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts5.Issuing.Tokens.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.Tokens.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var status: StripeContracts5.Issuing.Tokens.Request.Update.Status
        public var expand: [String]?

        public init(status: StripeContracts5.Issuing.Tokens.Request.Update.Status, expand: [String]? = nil) {
            self.status = status
            self.expand = expand
        }
    }
}

extension StripeContracts5.Issuing.Tokens {
    public enum Reply {}
}

extension StripeContracts5.Issuing.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.IssuingToken]
        public var hasMore: Bool
        public let object: StripeContracts5.Issuing.Tokens.Reply.List.Object
        public var url: String

        public init(data: [Stripe.IssuingToken], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.IssuingToken], hasMore: Bool, object: StripeContracts5.Issuing.Tokens.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts5.Issuing.Tokens.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts5.Issuing.Tokens.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts5.Issuing.Tokens.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts5.Issuing.Tokens.Request.ListQuery.Created {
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

extension StripeContracts5.Issuing.Tokens.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Tokens.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts5.Issuing.Tokens.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts5.Issuing.Tokens.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case deleted
        case requested
        case suspended
    }
}

extension StripeContracts5.Issuing.Tokens.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Tokens.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts5.Issuing.Tokens.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.Issuing.Tokens.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.Issuing.Tokens.Request.Update.Status {
    public var description: String { rawValue }
}

extension StripeContracts5.Issuing.Tokens.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case deleted
        case suspended
    }
}
