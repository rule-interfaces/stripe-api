public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_4

extension StripeContracts1.V2.MoneyManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InboundTransfers: InboundTransfers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.InboundTransfers.Reply.List
            func create(
                _ headers: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.CreateHeaders,
                _ request: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementInboundTransfer
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementInboundTransfer
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers: HTTP.Interface {}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/inbound_transfers"
        HTTP.Query.form(StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/inbound_transfers"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/inbound_transfers"
        \.id
    }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers {
    public enum Request {}
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.ListQuery.Created?
        public var limit: Int64?
        public var page: String?

        public init(created: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.ListQuery.Created? = nil, limit: Int64? = nil, page: String? = nil) {
            self.created = created
            self.limit = limit
            self.page = page
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create.Amount
        public var from: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create.From
        public var to: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create.To
        public var description: String?
        public var metadata: [String: String]?

        public init(
            amount: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create.Amount,
            from: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create.From,
            to: StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create.To,
            description: String? = nil,
            metadata: [String: String]? = nil
        ) {
            self.amount = amount
            self.from = from
            self.to = to
            self.description = description
            self.metadata = metadata
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers {
    public enum Reply {}
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2MoneyManagementInboundTransfer]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2MoneyManagementInboundTransfer], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.ListQuery {
    @Form(keys: .snake)
    public struct Created: Hashable, Sendable, Form.Coded {
        public var gt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var gte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            gt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var paymentMethod: String
        public var currency: String?

        public init(paymentMethod: String, currency: String? = nil) {
            self.paymentMethod = paymentMethod
            self.currency = currency
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.InboundTransfers.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct To: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var financialAccount: String

        public init(currency: String, financialAccount: String) {
            self.currency = currency
            self.financialAccount = financialAccount
        }
    }
}
