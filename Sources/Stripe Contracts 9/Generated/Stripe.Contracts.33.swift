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
public import Stripe_Types_7

extension StripeContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Topups: Topups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts9.Topups.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.Topups.Reply.List
            func create(_ headers: StripeContracts9.Topups.Request.CreateHeaders, _ request: StripeContracts9.Topups.Request.Create) async throws(Stripe.Failure) -> Stripe.Topup
            func get(topup: String, _ query: StripeContracts9.Topups.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Topup
            func update(topup: String, _ headers: StripeContracts9.Topups.Request.UpdateHeaders, _ request: StripeContracts9.Topups.Request.Update) async throws(Stripe.Failure) -> Stripe.Topup
            func cancel(topup: String, _ headers: StripeContracts9.Topups.Request.CancelHeaders, _ request: StripeContracts9.Topups.Request.Cancel) async throws(Stripe.Failure) -> Stripe.Topup
        }
    }
}

extension StripeContracts9.Topups: HTTP.Interface {}

extension StripeContracts9.Topups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/topups"
        HTTP.Query.form(StripeContracts9.Topups.Request.ListQuery.self)
    }
}

extension StripeContracts9.Topups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/topups"
        HTTP.Header.record(StripeContracts9.Topups.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.Topups.Request.Create.self)
    }
}

extension StripeContracts9.Topups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/topups"
        \.topup
        HTTP.Query.form(StripeContracts9.Topups.Request.GetQuery.self)
    }
}

extension StripeContracts9.Topups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/topups"
        \.topup
        HTTP.Header.record(StripeContracts9.Topups.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts9.Topups.Request.Update.self)
    }
}

extension StripeContracts9.Topups.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/topups"
        \.topup
        "cancel"
        HTTP.Header.record(StripeContracts9.Topups.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts9.Topups.Request.Cancel.self)
    }
}

extension StripeContracts9.Topups {
    public enum Request {}
}

extension StripeContracts9.Topups.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var amount: StripeContracts9.Topups.Request.ListQuery.Amount?
        public var created: StripeContracts9.Topups.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts9.Topups.Request.ListQuery.Status?

        public init(
            amount: StripeContracts9.Topups.Request.ListQuery.Amount? = nil,
            created: StripeContracts9.Topups.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts9.Topups.Request.ListQuery.Status? = nil
        ) {
            self.amount = amount
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts9.Topups.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Topups.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: String
        public var description: String?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var paymentMethod: String?
        public var paymentMethodOptions: StripeContracts9.Topups.Request.Create.PaymentMethodOptions?
        public var source: String?
        public var statementDescriptor: String?
        public var transferGroup: String?

        public init(
            amount: Int64,
            currency: String,
            description: String? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            paymentMethod: String? = nil,
            paymentMethodOptions: StripeContracts9.Topups.Request.Create.PaymentMethodOptions? = nil,
            source: String? = nil,
            statementDescriptor: String? = nil,
            transferGroup: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.description = description
            self.expand = expand
            self.metadata = metadata
            self.paymentMethod = paymentMethod
            self.paymentMethodOptions = paymentMethodOptions
            self.source = source
            self.statementDescriptor = statementDescriptor
            self.transferGroup = transferGroup
        }
    }
}

extension StripeContracts9.Topups.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Topups.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Topups.Request {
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

extension StripeContracts9.Topups.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Topups.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Topups {
    public enum Reply {}
}

extension StripeContracts9.Topups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Topup]
        public var hasMore: Bool
        public let object: StripeContracts9.Topups.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Topup], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Topup], hasMore: Bool, object: StripeContracts9.Topups.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.Topups.Request.ListQuery.Amount {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts9.Topups.Request.ListQuery.Amount.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts9.Topups.Request.ListQuery.Amount.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts9.Topups.Request.ListQuery.Amount {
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

extension StripeContracts9.Topups.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts9.Topups.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts9.Topups.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts9.Topups.Request.ListQuery.Created {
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

extension StripeContracts9.Topups.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts9.Topups.Request.ListQuery {
    public indirect enum Amount: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts9.Topups.Request.ListQuery.Amount.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts9.Topups.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts9.Topups.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts9.Topups.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case failed
        case pending
        case succeeded
    }
}

extension StripeContracts9.Topups.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.Topups.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts9.Topups.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Topups.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Topups.Request.Create.PaymentMethodOptions.UsBankAccount.Network {
    public var description: String { rawValue }
}

extension StripeContracts9.Topups.Request.Create.PaymentMethodOptions.UsBankAccount {
    public enum Network: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ach
    }
}

extension StripeContracts9.Topups.Request.Create.PaymentMethodOptions {
    @Form(keys: .snake)
    public struct UsBankAccount: Hashable, Sendable, Form.Coded {
        public let network: StripeContracts9.Topups.Request.Create.PaymentMethodOptions.UsBankAccount.Network

        public init() {
            self.network = .ach
        }

        private init(network: StripeContracts9.Topups.Request.Create.PaymentMethodOptions.UsBankAccount.Network) {
            self.network = network
        }
    }
}

extension StripeContracts9.Topups.Request.Create {
    @Form(keys: .snake)
    public struct PaymentMethodOptions: Hashable, Sendable, Form.Coded {
        public var usBankAccount: StripeContracts9.Topups.Request.Create.PaymentMethodOptions.UsBankAccount?

        public init(usBankAccount: StripeContracts9.Topups.Request.Create.PaymentMethodOptions.UsBankAccount? = nil) {
            self.usBankAccount = usBankAccount
        }
    }
}

extension StripeContracts9.Topups.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Topups.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Topups.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Topups.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
