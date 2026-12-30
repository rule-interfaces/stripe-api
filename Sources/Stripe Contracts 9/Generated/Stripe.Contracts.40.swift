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

extension StripeContracts9.Treasury {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InboundTransfers: InboundTransfers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts9.Treasury.InboundTransfers.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts9.Treasury.InboundTransfers.Reply.List
            func create(
                _ headers: StripeContracts9.Treasury.InboundTransfers.Request.CreateHeaders,
                _ request: StripeContracts9.Treasury.InboundTransfers.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TreasuryInboundTransfer
            func cancel(
                inboundTransfer: String,
                _ headers: StripeContracts9.Treasury.InboundTransfers.Request.CancelHeaders,
                _ request: StripeContracts9.Treasury.InboundTransfers.Request.Cancel
            ) async throws(Stripe.Failure) -> Stripe.TreasuryInboundTransfer
            func get(inboundTransfer: String, _ query: StripeContracts9.Treasury.InboundTransfers.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TreasuryInboundTransfer
        }
    }
}

extension StripeContracts9.Treasury.InboundTransfers: HTTP.Interface {}

extension StripeContracts9.Treasury.InboundTransfers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/inbound_transfers"
        HTTP.Query.form(StripeContracts9.Treasury.InboundTransfers.Request.ListQuery.self)
    }
}

extension StripeContracts9.Treasury.InboundTransfers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/treasury/inbound_transfers"
        HTTP.Header.record(StripeContracts9.Treasury.InboundTransfers.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts9.Treasury.InboundTransfers.Request.Create.self)
    }
}

extension StripeContracts9.Treasury.InboundTransfers.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/treasury/inbound_transfers"
        \.inboundTransfer
        "cancel"
        HTTP.Header.record(StripeContracts9.Treasury.InboundTransfers.Request.CancelHeaders.self)
        HTTP.Body.form(StripeContracts9.Treasury.InboundTransfers.Request.Cancel.self)
    }
}

extension StripeContracts9.Treasury.InboundTransfers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/treasury/inbound_transfers"
        \.inboundTransfer
        HTTP.Query.form(StripeContracts9.Treasury.InboundTransfers.Request.GetQuery.self)
    }
}

extension StripeContracts9.Treasury.InboundTransfers {
    public enum Request {}
}

extension StripeContracts9.Treasury.InboundTransfers.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var financialAccount: String
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts9.Treasury.InboundTransfers.Request.ListQuery.Status?

        public init(
            financialAccount: String,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts9.Treasury.InboundTransfers.Request.ListQuery.Status? = nil
        ) {
            self.financialAccount = financialAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts9.Treasury.InboundTransfers.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.InboundTransfers.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var financialAccount: String
        public var originPaymentMethod: String
        public var description: String?
        public var expand: [String]?
        public var metadata: [String: String]?
        public var statementDescriptor: String?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            financialAccount: String,
            originPaymentMethod: String,
            description: String? = nil,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            statementDescriptor: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.financialAccount = financialAccount
            self.originPaymentMethod = originPaymentMethod
            self.description = description
            self.expand = expand
            self.metadata = metadata
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension StripeContracts9.Treasury.InboundTransfers.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.InboundTransfers.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.InboundTransfers.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts9.Treasury.InboundTransfers {
    public enum Reply {}
}

extension StripeContracts9.Treasury.InboundTransfers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TreasuryInboundTransfer]
        public var hasMore: Bool
        public let object: StripeContracts9.Treasury.InboundTransfers.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TreasuryInboundTransfer], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TreasuryInboundTransfer], hasMore: Bool, object: StripeContracts9.Treasury.InboundTransfers.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts9.Treasury.InboundTransfers.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.InboundTransfers.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case failed
        case processing
        case succeeded
    }
}

extension StripeContracts9.Treasury.InboundTransfers.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts9.Treasury.InboundTransfers.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts9.Treasury.InboundTransfers.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Treasury.InboundTransfers.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.Treasury.InboundTransfers.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.Treasury.InboundTransfers.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
