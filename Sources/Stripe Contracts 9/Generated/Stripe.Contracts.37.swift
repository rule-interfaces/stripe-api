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

extension StripeContracts9.Treasury {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DebitReversals: DebitReversals.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts9.Treasury.DebitReversals.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.Treasury.DebitReversals.Reply.List
            func create(
                _ headers: StripeContracts9.Treasury.DebitReversals.Request.CreateHeaders,
                _ request: StripeContracts9.Treasury.DebitReversals.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TreasuryDebitReversal
            func get(debitReversal: String, _ query: StripeContracts9.Treasury.DebitReversals.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TreasuryDebitReversal
        }
    }
}

extension StripeContracts9.Treasury.DebitReversals: HTTP.Interface {}

extension StripeContracts9.Treasury.DebitReversals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/debit_reversals"
        HTTP.Query.form(StripeContracts9.Treasury.DebitReversals.Request.ListQuery.self)
    }
}

extension StripeContracts9.Treasury.DebitReversals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/treasury/debit_reversals"
        HTTP.Header.record(StripeContracts9.Treasury.DebitReversals.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.Treasury.DebitReversals.Request.Create.self)
    }
}

extension StripeContracts9.Treasury.DebitReversals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/debit_reversals"
        \.debitReversal
        HTTP.Query.form(StripeContracts9.Treasury.DebitReversals.Request.GetQuery.self)
    }
}

extension StripeContracts9.Treasury.DebitReversals {
    public enum Request {}
}

extension StripeContracts9.Treasury.DebitReversals.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var financialAccount: String
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var receivedDebit: String?
        public var resolution: StripeContracts9.Treasury.DebitReversals.Request.ListQuery.Resolution?
        public var startingAfter: String?
        public var status: StripeContracts9.Treasury.DebitReversals.Request.ListQuery.Status?

        public init(
            financialAccount: String,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            receivedDebit: String? = nil,
            resolution: StripeContracts9.Treasury.DebitReversals.Request.ListQuery.Resolution? = nil,
            startingAfter: String? = nil,
            status: StripeContracts9.Treasury.DebitReversals.Request.ListQuery.Status? = nil
        ) {
            self.financialAccount = financialAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.receivedDebit = receivedDebit
            self.resolution = resolution
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts9.Treasury.DebitReversals.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.DebitReversals.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var receivedDebit: String
        public var expand: [String]?
        public var metadata: [String: String]?

        public init(receivedDebit: String, expand: [String]? = nil, metadata: [String: String]? = nil) {
            self.receivedDebit = receivedDebit
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts9.Treasury.DebitReversals.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.DebitReversals {
    public enum Reply {}
}

extension StripeContracts9.Treasury.DebitReversals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TreasuryDebitReversal]
        public var hasMore: Bool
        public let object: StripeContracts9.Treasury.DebitReversals.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TreasuryDebitReversal], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TreasuryDebitReversal], hasMore: Bool, object: StripeContracts9.Treasury.DebitReversals.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.Treasury.DebitReversals.Request.ListQuery.Resolution {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.DebitReversals.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.DebitReversals.Request.ListQuery {
    public enum Resolution: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lost
        case won
    }
}

extension StripeContracts9.Treasury.DebitReversals.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case completed
        case processing
    }
}

extension StripeContracts9.Treasury.DebitReversals.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.DebitReversals.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts9.Treasury.DebitReversals.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Treasury.DebitReversals.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
