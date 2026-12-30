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
public import Stripe_Types_4

extension StripeContracts1.V2.MoneyManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FinancialAccounts: FinancialAccounts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.FinancialAccounts.Reply.List
            func get(id: String, _ query: StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementFinancialAccount
            func update(
                id: String,
                _ headers: StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.UpdateHeaders,
                _ request: StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementFinancialAccount
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts: HTTP.Interface {}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/financial_accounts"
        HTTP.Query.form(StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/financial_accounts"
        \.id
        HTTP.Query.form(StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.GetQuery.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/financial_accounts"
        \.id
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.UpdateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.Update.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts {
    public enum Request {}
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var include: [String]?
        public var limit: Int64?
        public var page: String?
        public var statuses: [StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.ListQuery.Statuses]?

        public init(include: [String]? = nil, limit: Int64? = nil, page: String? = nil, statuses: [StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.ListQuery.Statuses]? = nil) {
            self.include = include
            self.limit = limit
            self.page = page
            self.statuses = statuses
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var metadata: [String: String]?

        public init(displayName: String? = nil, metadata: [String: String]? = nil) {
            self.displayName = displayName
            self.metadata = metadata
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts {
    public enum Reply {}
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2MoneyManagementFinancialAccount]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2MoneyManagementFinancialAccount], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.ListQuery.Statuses {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.ListQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case closed
        case open
        case pending
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAccounts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
