public import Coder
import Coder_Macros
public import Form
import Form_ISO_4217
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import ISO_4217
public import Interface
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payouts: Payouts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts6.Payouts.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.Payouts.Reply.List
            func create(_ headers: StripeContracts6.Payouts.Request.CreateHeaders, _ request: StripeContracts6.Payouts.Request.Create) async throws(Stripe.Failure) -> Stripe.Payout
            func get(payout: String, _ query: StripeContracts6.Payouts.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Payout
            func update(payout: String, _ headers: StripeContracts6.Payouts.Request.UpdateHeaders, _ request: StripeContracts6.Payouts.Request.Update) async throws(Stripe.Failure) -> Stripe.Payout
            func cancel(payout: String, _ headers: StripeContracts6.Payouts.Request.CancelHeaders, _ request: StripeContracts6.Payouts.Request.Cancel) async throws(Stripe.Failure) -> Stripe.Payout
            func reverse(payout: String, _ headers: StripeContracts6.Payouts.Request.ReverseHeaders, _ request: StripeContracts6.Payouts.Request.Reverse) async throws(Stripe.Failure) -> Stripe.Payout
        }
    }
}

extension StripeContracts6.Payouts: HTTP.Interface {}

extension StripeContracts6.Payouts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payouts"
        HTTP.Query.form(StripeContracts6.Payouts.Request.ListQuery.self)
    }
}

extension StripeContracts6.Payouts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payouts"
        HTTP.Header.record(StripeContracts6.Payouts.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.Payouts.Request.Create.self)
    }
}

extension StripeContracts6.Payouts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payouts"
        \.payout
        HTTP.Query.form(StripeContracts6.Payouts.Request.GetQuery.self)
    }
}

extension StripeContracts6.Payouts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payouts"
        \.payout
        HTTP.Header.record(StripeContracts6.Payouts.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts6.Payouts.Request.Update.self)
    }
}

extension StripeContracts6.Payouts.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payouts"
        \.payout
        "cancel"
        HTTP.Header.record(StripeContracts6.Payouts.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts6.Payouts.Request.Cancel.self)
    }
}

extension StripeContracts6.Payouts.Reverse: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payouts"
        \.payout
        "reverse"
        HTTP.Header.record(StripeContracts6.Payouts.Request.ReverseHeaders.self)
        HTTP.Body.form(StripeContracts6.Payouts.Request.Reverse.self)
    }
}

extension StripeContracts6.Payouts {
    public enum Request {}
}

extension StripeContracts6.Payouts.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var arrivalDate: StripeContracts6.Payouts.Request.ListQuery.ArrivalDate?
        public var created: StripeContracts6.Payouts.Request.ListQuery.Created?
        public var destination: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: String?

        public init(
            arrivalDate: StripeContracts6.Payouts.Request.ListQuery.ArrivalDate? = nil,
            created: StripeContracts6.Payouts.Request.ListQuery.Created? = nil,
            destination: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: String? = nil
        ) {
            self.arrivalDate = arrivalDate
            self.created = created
            self.destination = destination
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts6.Payouts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Payouts.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var description: String?
        public var destination: String?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var method: StripeContracts6.Payouts.Request.Create.Method?
        public var payoutMethod: String?
        public var sourceType: StripeContracts6.Payouts.Request.Create.SourceType?
        public var statementDescriptor: String?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            description: String? = nil,
            destination: String? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            method: StripeContracts6.Payouts.Request.Create.Method? = nil,
            payoutMethod: String? = nil,
            sourceType: StripeContracts6.Payouts.Request.Create.SourceType? = nil,
            statementDescriptor: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.description = description
            self.destination = destination
            self.expand = expand
            self.metadata = metadata
            self.method = method
            self.payoutMethod = payoutMethod
            self.sourceType = sourceType
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension StripeContracts6.Payouts.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.Payouts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Payouts.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?

        public init(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts6.Payouts.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Payouts.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.Payouts.Request {
    public struct ReverseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Payouts.Request {
    @Form(keys: .snake)
    public struct Reverse: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var metadata: [String: String]?

        public init(expand: [String]? = nil, metadata: [String: String]? = nil) {
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts6.Payouts {
    public enum Reply {}
}

extension StripeContracts6.Payouts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Payout]
        public var hasMore: Bool
        public let object: StripeContracts6.Payouts.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Payout], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Payout], hasMore: Bool, object: StripeContracts6.Payouts.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.Payouts.Request.ListQuery.ArrivalDate {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts6.Payouts.Request.ListQuery.ArrivalDate.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts6.Payouts.Request.ListQuery.ArrivalDate.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts6.Payouts.Request.ListQuery.ArrivalDate {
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

extension StripeContracts6.Payouts.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts6.Payouts.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts6.Payouts.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts6.Payouts.Request.ListQuery.Created {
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

extension StripeContracts6.Payouts.Request.ListQuery {
    public indirect enum ArrivalDate: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts6.Payouts.Request.ListQuery.ArrivalDate.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts6.Payouts.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts6.Payouts.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts6.Payouts.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.Payouts.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.Payouts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Payouts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Payouts.Request.Create.Method {
    public var description: String { rawValue }
}

extension StripeContracts6.Payouts.Request.Create.SourceType {
    public var description: String { rawValue }
}

extension StripeContracts6.Payouts.Request.Create {
    public enum Method: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case instant
        case standard
    }
}

extension StripeContracts6.Payouts.Request.Create {
    public enum SourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bankAccount = "bank_account"
        case card
        case fpx
    }
}

extension StripeContracts6.Payouts.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Payouts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Payouts.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Payouts.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.Payouts.Request.ReverseHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.Payouts.Request.ReverseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
