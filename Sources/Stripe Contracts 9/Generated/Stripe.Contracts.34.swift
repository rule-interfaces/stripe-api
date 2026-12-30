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

extension StripeContracts9.Transfers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reversals: Reversals.Interface, Sendable {
        public protocol Interface {
            func get(transfer: String, id: String, _ query: StripeContracts9.Transfers.Reversals.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TransferReversal
            func update(
                transfer: String,
                id: String,
                _ headers: StripeContracts9.Transfers.Reversals.Request.UpdateHeaders,
                _ request: StripeContracts9.Transfers.Reversals.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.TransferReversal
            func list(transfer: String, _ query: StripeContracts9.Transfers.Reversals.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.Transfers.Reversals.Reply.List
            func create(
                transfer: String,
                _ headers: StripeContracts9.Transfers.Reversals.Request.CreateHeaders,
                _ request: StripeContracts9.Transfers.Reversals.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TransferReversal
        }
    }
}

extension StripeContracts9.Transfers.Reversals: HTTP.Interface {}

extension StripeContracts9.Transfers.Reversals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transfers"
        \.transfer
        "reversals"
        \.id
        HTTP.Query.form(StripeContracts9.Transfers.Reversals.Request.GetQuery.self)
    }
}

extension StripeContracts9.Transfers.Reversals.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/transfers"
        \.transfer
        "reversals"
        \.id
        HTTP.Header.record(StripeContracts9.Transfers.Reversals.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts9.Transfers.Reversals.Request.Update.self)
    }
}

extension StripeContracts9.Transfers.Reversals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/transfers"
        \.transfer
        "reversals"
        HTTP.Query.form(StripeContracts9.Transfers.Reversals.Request.ListQuery.self)
    }
}

extension StripeContracts9.Transfers.Reversals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/transfers"
        \.transfer
        "reversals"
        HTTP.Header.record(StripeContracts9.Transfers.Reversals.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.Transfers.Reversals.Request.Create.self)
    }
}

extension StripeContracts9.Transfers.Reversals {
    public enum Request {}
}

extension StripeContracts9.Transfers.Reversals.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Transfers.Reversals.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Transfers.Reversals.Request {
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

extension StripeContracts9.Transfers.Reversals.Request {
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

extension StripeContracts9.Transfers.Reversals.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Transfers.Reversals.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var description: String?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var refundApplicationFee: Bool?

        public init(amount: Int64? = nil, description: String? = nil, expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, refundApplicationFee: Bool? = nil) {
            self.amount = amount
            self.description = description
            self.expand = expand
            self.metadata = metadata
            self.refundApplicationFee = refundApplicationFee
        }
    }
}

extension StripeContracts9.Transfers.Reversals {
    public enum Reply {}
}

extension StripeContracts9.Transfers.Reversals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TransferReversal]
        public var hasMore: Bool
        public let object: StripeContracts9.Transfers.Reversals.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TransferReversal], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TransferReversal], hasMore: Bool, object: StripeContracts9.Transfers.Reversals.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.Transfers.Reversals.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Transfers.Reversals.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Transfers.Reversals.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.Transfers.Reversals.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts9.Transfers.Reversals.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Transfers.Reversals.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
