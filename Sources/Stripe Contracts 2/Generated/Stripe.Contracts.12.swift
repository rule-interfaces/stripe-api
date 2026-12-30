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

extension StripeContracts2.ApplicationFees {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refunds: Refunds.Interface, Sendable {
        public protocol Interface {
            func get(fee: String, id: String, _ query: StripeContracts2.ApplicationFees.Refunds.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.FeeRefund
            func update(
                fee: String,
                id: String,
                _ headers: StripeContracts2.ApplicationFees.Refunds.Request.UpdateHeaders,
                _ request: StripeContracts2.ApplicationFees.Refunds.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.FeeRefund
            func list(fee: String, _ query: StripeContracts2.ApplicationFees.Refunds.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.ApplicationFees.Refunds.Reply.List
            func create(
                fee: String,
                _ headers: StripeContracts2.ApplicationFees.Refunds.Request.CreateHeaders,
                _ request: StripeContracts2.ApplicationFees.Refunds.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.FeeRefund
        }
    }
}

extension StripeContracts2.ApplicationFees.Refunds: HTTP.Interface {}

extension StripeContracts2.ApplicationFees.Refunds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/application_fees"
        \.fee
        "refunds"
        \.id
        HTTP.Query.form(StripeContracts2.ApplicationFees.Refunds.Request.GetQuery.self)
    }
}

extension StripeContracts2.ApplicationFees.Refunds.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/application_fees"
        \.fee
        "refunds"
        \.id
        HTTP.Header.record(StripeContracts2.ApplicationFees.Refunds.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts2.ApplicationFees.Refunds.Request.Update.self)
    }
}

extension StripeContracts2.ApplicationFees.Refunds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/application_fees"
        \.fee
        "refunds"
        HTTP.Query.form(StripeContracts2.ApplicationFees.Refunds.Request.ListQuery.self)
    }
}

extension StripeContracts2.ApplicationFees.Refunds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/application_fees"
        \.fee
        "refunds"
        HTTP.Header.record(StripeContracts2.ApplicationFees.Refunds.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.ApplicationFees.Refunds.Request.Create.self)
    }
}

extension StripeContracts2.ApplicationFees.Refunds {
    public enum Request {}
}

extension StripeContracts2.ApplicationFees.Refunds.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.ApplicationFees.Refunds.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.ApplicationFees.Refunds.Request {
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

extension StripeContracts2.ApplicationFees.Refunds.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts2.ApplicationFees.Refunds.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.ApplicationFees.Refunds.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var expand: [String]?
        public var metadata: [String: String]?

        public init(amount: Int64? = nil, expand: [String]? = nil, metadata: [String: String]? = nil) {
            self.amount = amount
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts2.ApplicationFees.Refunds {
    public enum Reply {}
}

extension StripeContracts2.ApplicationFees.Refunds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.FeeRefund]
        public var hasMore: Bool
        public let object: StripeContracts2.ApplicationFees.Refunds.Reply.List.Object
        public var url: String

        public init(data: [Stripe.FeeRefund], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.FeeRefund], hasMore: Bool, object: StripeContracts2.ApplicationFees.Refunds.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.ApplicationFees.Refunds.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.ApplicationFees.Refunds.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.ApplicationFees.Refunds.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.ApplicationFees.Refunds.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts2.ApplicationFees.Refunds.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.ApplicationFees.Refunds.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
