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

extension StripeContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LinkedAccounts: LinkedAccounts.Interface, Sendable {
        public protocol Interface {
            var owners: StripeContracts5.LinkedAccounts.Owners { get }
            func list(_ query: StripeContracts5.LinkedAccounts.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts5.LinkedAccounts.Reply.List
            func get(account: String, _ query: StripeContracts5.LinkedAccounts.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount
            func disconnect(
                account: String,
                _ headers: StripeContracts5.LinkedAccounts.Request.DisconnectHeaders,
                _ request: StripeContracts5.LinkedAccounts.Request.Disconnect
            ) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount
            func refresh(
                account: String,
                _ headers: StripeContracts5.LinkedAccounts.Request.RefreshHeaders,
                _ request: StripeContracts5.LinkedAccounts.Request.Refresh
            ) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount
        }
    }
}

extension StripeContracts5.LinkedAccounts: HTTP.Interface {}

extension StripeContracts5.LinkedAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/linked_accounts"
        HTTP.Query.form(StripeContracts5.LinkedAccounts.Request.ListQuery.self)
    }
}

extension StripeContracts5.LinkedAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/linked_accounts"
        \.account
        HTTP.Query.form(StripeContracts5.LinkedAccounts.Request.GetQuery.self)
    }
}

extension StripeContracts5.LinkedAccounts.Disconnect: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/linked_accounts"
        \.account
        "disconnect"
        HTTP.Header.record(StripeContracts5.LinkedAccounts.Request.DisconnectHeaders.self)
        HTTP.Body.form(StripeContracts5.LinkedAccounts.Request.Disconnect.self)
    }
}

extension StripeContracts5.LinkedAccounts.Refresh: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/linked_accounts"
        \.account
        "refresh"
        HTTP.Header.record(StripeContracts5.LinkedAccounts.Request.RefreshHeaders.self)
        HTTP.Body.form(StripeContracts5.LinkedAccounts.Request.Refresh.self)
    }
}

extension StripeContracts5.LinkedAccounts {
    public enum Request {}
}

extension StripeContracts5.LinkedAccounts.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accountHolder: StripeContracts5.LinkedAccounts.Request.ListQuery.AccountHolder?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var session: String?
        public var startingAfter: String?

        public init(
            accountHolder: StripeContracts5.LinkedAccounts.Request.ListQuery.AccountHolder? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            session: String? = nil,
            startingAfter: String? = nil
        ) {
            self.accountHolder = accountHolder
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.session = session
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts5.LinkedAccounts.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts5.LinkedAccounts.Request {
    public struct DisconnectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.LinkedAccounts.Request {
    @Form(keys: .snake)
    public struct Disconnect: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts5.LinkedAccounts.Request {
    public struct RefreshHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.LinkedAccounts.Request {
    @Form(keys: .snake)
    public struct Refresh: Hashable, Sendable, Form.Coded {
        public var features: [StripeContracts5.LinkedAccounts.Request.Refresh.Features]
        public var expand: [String]?

        public init(features: [StripeContracts5.LinkedAccounts.Request.Refresh.Features], expand: [String]? = nil) {
            self.features = features
            self.expand = expand
        }
    }
}

extension StripeContracts5.LinkedAccounts {
    public enum Reply {}
}

extension StripeContracts5.LinkedAccounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.FinancialConnectionsAccount]
        public var hasMore: Bool
        public let object: StripeContracts5.LinkedAccounts.Reply.List.Object
        public var url: String

        public init(data: [Stripe.FinancialConnectionsAccount], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.FinancialConnectionsAccount], hasMore: Bool, object: StripeContracts5.LinkedAccounts.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts5.LinkedAccounts.Request.ListQuery {
    @Form(keys: .snake)
    public struct AccountHolder: Hashable, Sendable, Form.Coded {
        public var account: String?
        public var customer: String?
        public var customerAccount: String?

        public init(account: String? = nil, customer: String? = nil, customerAccount: String? = nil) {
            self.account = account
            self.customer = customer
            self.customerAccount = customerAccount
        }
    }
}

extension StripeContracts5.LinkedAccounts.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts5.LinkedAccounts.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts5.LinkedAccounts.Request.DisconnectHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.LinkedAccounts.Request.DisconnectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.LinkedAccounts.Request.RefreshHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts5.LinkedAccounts.Request.RefreshHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts5.LinkedAccounts.Request.Refresh.Features {
    public var description: String { rawValue }
}

extension StripeContracts5.LinkedAccounts.Request.Refresh {
    public enum Features: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balance
        case ownership
        case transactions
    }
}
