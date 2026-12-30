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
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts1.V2.MoneyManagement.Transactions.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.Transactions.Reply.List
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementTransaction
            func update(
                id: String,
                _ headers: StripeContracts1.V2.MoneyManagement.Transactions.Request.UpdateHeaders,
                _ request: StripeContracts1.V2.MoneyManagement.Transactions.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementTransaction
            func refreshRegulatoryReceipt(
                id: String,
                _ headers: StripeContracts1.V2.MoneyManagement.Transactions.Request.RefreshRegulatoryReceiptHeaders
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementTransaction
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.Transactions: HTTP.Interface {}

extension StripeContracts1.V2.MoneyManagement.Transactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/transactions"
        HTTP.Query.form(StripeContracts1.V2.MoneyManagement.Transactions.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.Transactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/transactions"
        \.id
    }
}

extension StripeContracts1.V2.MoneyManagement.Transactions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/transactions"
        \.id
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.Transactions.Request.UpdateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.MoneyManagement.Transactions.Request.Update.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.Transactions.RefreshRegulatoryReceipt: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/transactions"
        \.id
        "refresh_regulatory_receipt"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.Transactions.Request.RefreshRegulatoryReceiptHeaders.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.Transactions {
    public enum Request {}
}

extension StripeContracts1.V2.MoneyManagement.Transactions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts1.V2.MoneyManagement.Transactions.Request.ListQuery.Created?
        public var financialAccount: String?
        public var flow: String?
        public var limit: Int64?
        public var page: String?

        public init(
            created: StripeContracts1.V2.MoneyManagement.Transactions.Request.ListQuery.Created? = nil,
            financialAccount: String? = nil,
            flow: String? = nil,
            limit: Int64? = nil,
            page: String? = nil
        ) {
            self.created = created
            self.financialAccount = financialAccount
            self.flow = flow
            self.limit = limit
            self.page = page
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.Transactions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.Transactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: [String: String]?

        public init(description: String? = nil, metadata: [String: String]? = nil) {
            self.description = description
            self.metadata = metadata
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.Transactions.Request {
    public struct RefreshRegulatoryReceiptHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.Transactions {
    public enum Reply {}
}

extension StripeContracts1.V2.MoneyManagement.Transactions.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2MoneyManagementTransaction]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2MoneyManagementTransaction], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.Transactions.Request.ListQuery {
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

extension StripeContracts1.V2.MoneyManagement.Transactions.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.Transactions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.Transactions.Request.RefreshRegulatoryReceiptHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.Transactions.Request.RefreshRegulatoryReceiptHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
