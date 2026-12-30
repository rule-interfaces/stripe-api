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

extension StripeContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApplicationFees: ApplicationFees.Interface, Sendable {
        public protocol Interface {
            var refunds: StripeContracts2.ApplicationFees.Refunds { get }
            func list(_ query: StripeContracts2.ApplicationFees.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.ApplicationFees.Reply.List
            func get(fee: String, _ query: StripeContracts2.ApplicationFees.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ApplicationFee
            func refund(
                fee: String,
                _ headers: StripeContracts2.ApplicationFees.Request.RefundHeaders,
                _ request: StripeContracts2.ApplicationFees.Request.Refund
            ) async throws(Stripe.Failure) -> Stripe.ApplicationFee
        }
    }
}

extension StripeContracts2.ApplicationFees: HTTP.Interface {}

extension StripeContracts2.ApplicationFees.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/application_fees"
        HTTP.Query.form(StripeContracts2.ApplicationFees.Request.ListQuery.self)
    }
}

extension StripeContracts2.ApplicationFees.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/application_fees"
        \.fee
        HTTP.Query.form(StripeContracts2.ApplicationFees.Request.GetQuery.self)
    }
}

extension StripeContracts2.ApplicationFees.Refund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/application_fees"
        \.fee
        "refund"
        HTTP.Header.record(StripeContracts2.ApplicationFees.Request.RefundHeaders.self)
        HTTP.Body.form(StripeContracts2.ApplicationFees.Request.Refund.self)
    }
}

extension StripeContracts2.ApplicationFees {
    public enum Request {}
}

extension StripeContracts2.ApplicationFees.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var charge: String?
        public var created: StripeContracts2.ApplicationFees.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            charge: String? = nil,
            created: StripeContracts2.ApplicationFees.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.charge = charge
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts2.ApplicationFees.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.ApplicationFees.Request {
    public struct RefundHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.ApplicationFees.Request {
    @Form(keys: .snake)
    public struct Refund: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var directive: String?
        public var expand: [String]?

        public init(amount: Int64? = nil, directive: String? = nil, expand: [String]? = nil) {
            self.amount = amount
            self.directive = directive
            self.expand = expand
        }
    }
}

extension StripeContracts2.ApplicationFees {
    public enum Reply {}
}

extension StripeContracts2.ApplicationFees.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.ApplicationFee]
        public var hasMore: Bool
        public let object: StripeContracts2.ApplicationFees.Reply.List.Object
        public var url: String

        public init(data: [Stripe.ApplicationFee], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.ApplicationFee], hasMore: Bool, object: StripeContracts2.ApplicationFees.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.ApplicationFees.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts2.ApplicationFees.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts2.ApplicationFees.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts2.ApplicationFees.Request.ListQuery.Created {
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

extension StripeContracts2.ApplicationFees.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts2.ApplicationFees.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts2.ApplicationFees.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.ApplicationFees.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts2.ApplicationFees.Request.RefundHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.ApplicationFees.Request.RefundHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
