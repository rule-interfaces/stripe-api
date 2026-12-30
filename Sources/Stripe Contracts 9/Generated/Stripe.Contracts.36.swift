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
    public struct CreditReversals: CreditReversals.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts9.Treasury.CreditReversals.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.Treasury.CreditReversals.Reply.List
            func create(
                _ headers: StripeContracts9.Treasury.CreditReversals.Request.CreateHeaders,
                _ request: StripeContracts9.Treasury.CreditReversals.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TreasuryCreditReversal
            func get(creditReversal: String, _ query: StripeContracts9.Treasury.CreditReversals.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TreasuryCreditReversal
        }
    }
}

extension StripeContracts9.Treasury.CreditReversals: HTTP.Interface {}

extension StripeContracts9.Treasury.CreditReversals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/credit_reversals"
        HTTP.Query.form(StripeContracts9.Treasury.CreditReversals.Request.ListQuery.self)
    }
}

extension StripeContracts9.Treasury.CreditReversals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/treasury/credit_reversals"
        HTTP.Header.record(StripeContracts9.Treasury.CreditReversals.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.Treasury.CreditReversals.Request.Create.self)
    }
}

extension StripeContracts9.Treasury.CreditReversals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/credit_reversals"
        \.creditReversal
        HTTP.Query.form(StripeContracts9.Treasury.CreditReversals.Request.GetQuery.self)
    }
}

extension StripeContracts9.Treasury.CreditReversals {
    public enum Request {}
}

extension StripeContracts9.Treasury.CreditReversals.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var financialAccount: String
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var receivedCredit: String?
        public var startingAfter: String?
        public var status: StripeContracts9.Treasury.CreditReversals.Request.ListQuery.Status?

        public init(
            financialAccount: String,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            receivedCredit: String? = nil,
            startingAfter: String? = nil,
            status: StripeContracts9.Treasury.CreditReversals.Request.ListQuery.Status? = nil
        ) {
            self.financialAccount = financialAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.receivedCredit = receivedCredit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts9.Treasury.CreditReversals.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.CreditReversals.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var receivedCredit: String
        public var expand: [String]?
        public var metadata: [String: String]?

        public init(receivedCredit: String, expand: [String]? = nil, metadata: [String: String]? = nil) {
            self.receivedCredit = receivedCredit
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts9.Treasury.CreditReversals.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.CreditReversals {
    public enum Reply {}
}

extension StripeContracts9.Treasury.CreditReversals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TreasuryCreditReversal]
        public var hasMore: Bool
        public let object: StripeContracts9.Treasury.CreditReversals.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TreasuryCreditReversal], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TreasuryCreditReversal], hasMore: Bool, object: StripeContracts9.Treasury.CreditReversals.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.Treasury.CreditReversals.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.CreditReversals.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case posted
        case processing
    }
}

extension StripeContracts9.Treasury.CreditReversals.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.CreditReversals.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts9.Treasury.CreditReversals.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Treasury.CreditReversals.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
