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

extension StripeContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transfers: Transfers.Interface, Sendable {
        public protocol Interface {
            var reversals: StripeContracts9.Transfers.Reversals { get }
            func list(_ query: StripeContracts9.Transfers.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.Transfers.Reply.List
            func create(_ headers: StripeContracts9.Transfers.Request.CreateHeaders, _ request: StripeContracts9.Transfers.Request.Create) async throws(Stripe.Failure) -> Stripe.Transfer
            func get(transfer: String, _ query: StripeContracts9.Transfers.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Transfer
            func update(
                transfer: String,
                _ headers: StripeContracts9.Transfers.Request.UpdateHeaders,
                _ request: StripeContracts9.Transfers.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.Transfer
        }
    }
}

extension StripeContracts9.Transfers: HTTP.Interface {}

extension StripeContracts9.Transfers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transfers"
        HTTP.Query.form(StripeContracts9.Transfers.Request.ListQuery.self)
    }
}

extension StripeContracts9.Transfers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/transfers"
        HTTP.Header.record(StripeContracts9.Transfers.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.Transfers.Request.Create.self)
    }
}

extension StripeContracts9.Transfers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transfers"
        \.transfer
        HTTP.Query.form(StripeContracts9.Transfers.Request.GetQuery.self)
    }
}

extension StripeContracts9.Transfers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/transfers"
        \.transfer
        HTTP.Header.record(StripeContracts9.Transfers.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts9.Transfers.Request.Update.self)
    }
}

extension StripeContracts9.Transfers {
    public enum Request {}
}

extension StripeContracts9.Transfers.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts9.Transfers.Request.ListQuery.Created?
        public var destination: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var transferGroup: String?

        public init(
            created: StripeContracts9.Transfers.Request.ListQuery.Created? = nil,
            destination: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            transferGroup: String? = nil
        ) {
            self.created = created
            self.destination = destination
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.transferGroup = transferGroup
        }
    }
}

extension StripeContracts9.Transfers.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Transfers.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var destination: String
        public var amount: Int64?
        public var description: String?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var sourceTransaction: String?
        public var sourceType: StripeContracts9.Transfers.Request.Create.SourceType?
        public var transferGroup: String?

        public init(
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            destination: String,
            amount: Int64? = nil,
            description: String? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            sourceTransaction: String? = nil,
            sourceType: StripeContracts9.Transfers.Request.Create.SourceType? = nil,
            transferGroup: String? = nil
        ) {
            self.currency = currency
            self.destination = destination
            self.amount = amount
            self.description = description
            self.expand = expand
            self.metadata = metadata
            self.sourceTransaction = sourceTransaction
            self.sourceType = sourceType
            self.transferGroup = transferGroup
        }
    }
}

extension StripeContracts9.Transfers.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Transfers.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Transfers.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var description: String?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?

        public init(description: String? = nil, expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.description = description
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts9.Transfers {
    public enum Reply {}
}

extension StripeContracts9.Transfers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Transfer]
        public var hasMore: Bool
        public let object: StripeContracts9.Transfers.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Transfer], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Transfer], hasMore: Bool, object: StripeContracts9.Transfers.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.Transfers.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts9.Transfers.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts9.Transfers.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts9.Transfers.Request.ListQuery.Created {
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

extension StripeContracts9.Transfers.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts9.Transfers.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts9.Transfers.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.Transfers.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts9.Transfers.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Transfers.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Transfers.Request.Create.SourceType {
    public var description: String { rawValue }
}

extension StripeContracts9.Transfers.Request.Create {
    public enum SourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bankAccount = "bank_account"
        case card
        case fpx
    }
}

extension StripeContracts9.Transfers.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Transfers.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
