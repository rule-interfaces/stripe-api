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

extension StripeContracts3.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BalanceTransactions: BalanceTransactions.Interface, Sendable {
        public protocol Interface {
            func list(
                customer: String,
                _ query: StripeContracts3.Customers.BalanceTransactions.Request.ListQuery
            ) async throws(Stripe.Failure) -> StripeContracts3.Customers.BalanceTransactions.Reply.List
            func create(
                customer: String,
                _ headers: StripeContracts3.Customers.BalanceTransactions.Request.CreateHeaders,
                _ request: StripeContracts3.Customers.BalanceTransactions.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.CustomerBalanceTransaction
            func get(customer: String, transaction: String, _ query: StripeContracts3.Customers.BalanceTransactions.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.CustomerBalanceTransaction
            func update(
                customer: String,
                transaction: String,
                _ headers: StripeContracts3.Customers.BalanceTransactions.Request.UpdateHeaders,
                _ request: StripeContracts3.Customers.BalanceTransactions.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.CustomerBalanceTransaction
        }
    }
}

extension StripeContracts3.Customers.BalanceTransactions: HTTP.Interface {}

extension StripeContracts3.Customers.BalanceTransactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "balance_transactions"
        HTTP.Query.form(StripeContracts3.Customers.BalanceTransactions.Request.ListQuery.self)
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        \.customer
        "balance_transactions"
        HTTP.Header.record(StripeContracts3.Customers.BalanceTransactions.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.Customers.BalanceTransactions.Request.Create.self)
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "balance_transactions"
        \.transaction
        HTTP.Query.form(StripeContracts3.Customers.BalanceTransactions.Request.GetQuery.self)
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        \.customer
        "balance_transactions"
        \.transaction
        HTTP.Header.record(StripeContracts3.Customers.BalanceTransactions.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts3.Customers.BalanceTransactions.Request.Update.self)
    }
}

extension StripeContracts3.Customers.BalanceTransactions {
    public enum Request {}
}

extension StripeContracts3.Customers.BalanceTransactions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts3.Customers.BalanceTransactions.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var invoice: String?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            created: StripeContracts3.Customers.BalanceTransactions.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            invoice: String? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.invoice = invoice
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var description: String?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, description: String? = nil, expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.amount = amount
            self.currency = currency
            self.description = description
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Request {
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

extension StripeContracts3.Customers.BalanceTransactions {
    public enum Reply {}
}

extension StripeContracts3.Customers.BalanceTransactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.CustomerBalanceTransaction]
        public var hasMore: Bool
        public let object: StripeContracts3.Customers.BalanceTransactions.Reply.List.Object
        public var url: String

        public init(data: [Stripe.CustomerBalanceTransaction], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.CustomerBalanceTransaction], hasMore: Bool, object: StripeContracts3.Customers.BalanceTransactions.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts3.Customers.BalanceTransactions.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts3.Customers.BalanceTransactions.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Request.ListQuery.Created {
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

extension StripeContracts3.Customers.BalanceTransactions.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts3.Customers.BalanceTransactions.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.BalanceTransactions.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Customers.BalanceTransactions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.BalanceTransactions.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Customers.BalanceTransactions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
