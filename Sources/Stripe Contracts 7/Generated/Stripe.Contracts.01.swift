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

extension StripeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refunds: Refunds.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts7.Refunds.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts7.Refunds.Reply.List
            func create(_ headers: StripeContracts7.Refunds.Request.CreateHeaders, _ request: StripeContracts7.Refunds.Request.Create) async throws(Stripe.Failure) -> Stripe.Refund
            func get(refund: String, _ query: StripeContracts7.Refunds.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Refund
            func update(refund: String, _ headers: StripeContracts7.Refunds.Request.UpdateHeaders, _ request: StripeContracts7.Refunds.Request.Update) async throws(Stripe.Failure) -> Stripe.Refund
            func cancel(refund: String, _ headers: StripeContracts7.Refunds.Request.CancelHeaders, _ request: StripeContracts7.Refunds.Request.Cancel) async throws(Stripe.Failure) -> Stripe.Refund
        }
    }
}

extension StripeContracts7.Refunds: HTTP.Interface {}

extension StripeContracts7.Refunds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/refunds"
        HTTP.Query.form(StripeContracts7.Refunds.Request.ListQuery.self)
    }
}

extension StripeContracts7.Refunds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/refunds"
        HTTP.Header.record(StripeContracts7.Refunds.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts7.Refunds.Request.Create.self)
    }
}

extension StripeContracts7.Refunds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/refunds"
        \.refund
        HTTP.Query.form(StripeContracts7.Refunds.Request.GetQuery.self)
    }
}

extension StripeContracts7.Refunds.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/refunds"
        \.refund
        HTTP.Header.record(StripeContracts7.Refunds.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts7.Refunds.Request.Update.self)
    }
}

extension StripeContracts7.Refunds.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/refunds"
        \.refund
        "cancel"
        HTTP.Header.record(StripeContracts7.Refunds.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts7.Refunds.Request.Cancel.self)
    }
}

extension StripeContracts7.Refunds {
    public enum Request {}
}

extension StripeContracts7.Refunds.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var charge: String?
        public var created: StripeContracts7.Refunds.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var paymentIntent: String?
        public var startingAfter: String?

        public init(
            charge: String? = nil,
            created: StripeContracts7.Refunds.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            paymentIntent: String? = nil,
            startingAfter: String? = nil
        ) {
            self.charge = charge
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.paymentIntent = paymentIntent
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts7.Refunds.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Refunds.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var charge: String?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customer: String?
        public var expand: [String]?
        public var instructionsEmail: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var origin: String?
        public var paymentIntent: String?
        public var reason: StripeContracts7.Refunds.Request.Create.Reason?
        public var refundApplicationFee: Bool?
        public var reverseTransfer: Bool?

        public init(
            amount: Int64? = nil,
            charge: String? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customer: String? = nil,
            expand: [String]? = nil,
            instructionsEmail: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            origin: String? = nil,
            paymentIntent: String? = nil,
            reason: StripeContracts7.Refunds.Request.Create.Reason? = nil,
            refundApplicationFee: Bool? = nil,
            reverseTransfer: Bool? = nil
        ) {
            self.amount = amount
            self.charge = charge
            self.currency = currency
            self.customer = customer
            self.expand = expand
            self.instructionsEmail = instructionsEmail
            self.metadata = metadata
            self.origin = origin
            self.paymentIntent = paymentIntent
            self.reason = reason
            self.refundApplicationFee = refundApplicationFee
            self.reverseTransfer = reverseTransfer
        }
    }
}

extension StripeContracts7.Refunds.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts7.Refunds.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Refunds.Request {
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

extension StripeContracts7.Refunds.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Refunds.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts7.Refunds {
    public enum Reply {}
}

extension StripeContracts7.Refunds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Refund]
        public var hasMore: Bool
        public let object: StripeContracts7.Refunds.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Refund], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Refund], hasMore: Bool, object: StripeContracts7.Refunds.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts7.Refunds.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts7.Refunds.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts7.Refunds.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts7.Refunds.Request.ListQuery.Created {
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

extension StripeContracts7.Refunds.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts7.Refunds.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts7.Refunds.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts7.Refunds.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts7.Refunds.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Refunds.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Refunds.Request.Create.Reason {
    public var description: String { rawValue }
}

extension StripeContracts7.Refunds.Request.Create {
    public enum Reason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case duplicate
        case fraudulent
        case requestedByCustomer = "requested_by_customer"
    }
}

extension StripeContracts7.Refunds.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Refunds.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts7.Refunds.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts7.Refunds.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
