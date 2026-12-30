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

extension StripeContracts4.FinancialConnections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var owners: StripeContracts4.FinancialConnections.Accounts.Owners { get }
            func list(_ query: StripeContracts4.FinancialConnections.Accounts.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.FinancialConnections.Accounts.Reply.List
            func get(account: String, _ query: StripeContracts4.FinancialConnections.Accounts.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount
            func disconnect(
                account: String,
                _ headers: StripeContracts4.FinancialConnections.Accounts.Request.DisconnectHeaders,
                _ request: StripeContracts4.FinancialConnections.Accounts.Request.Disconnect
            ) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount
            func refresh(
                account: String,
                _ headers: StripeContracts4.FinancialConnections.Accounts.Request.RefreshHeaders,
                _ request: StripeContracts4.FinancialConnections.Accounts.Request.Refresh
            ) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount
            func subscribe(
                account: String,
                _ headers: StripeContracts4.FinancialConnections.Accounts.Request.SubscribeHeaders,
                _ request: StripeContracts4.FinancialConnections.Accounts.Request.Subscribe
            ) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount
            func unsubscribe(
                account: String,
                _ headers: StripeContracts4.FinancialConnections.Accounts.Request.UnsubscribeHeaders,
                _ request: StripeContracts4.FinancialConnections.Accounts.Request.Unsubscribe
            ) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsAccount
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts: HTTP.Interface {}

extension StripeContracts4.FinancialConnections.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_connections/accounts"
        HTTP.Query.form(StripeContracts4.FinancialConnections.Accounts.Request.ListQuery.self)
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_connections/accounts"
        \.account
        HTTP.Query.form(StripeContracts4.FinancialConnections.Accounts.Request.GetQuery.self)
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Disconnect: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/financial_connections/accounts"
        \.account
        "disconnect"
        HTTP.Header.record(StripeContracts4.FinancialConnections.Accounts.Request.DisconnectHeaders.self)
        HTTP.Body.form(StripeContracts4.FinancialConnections.Accounts.Request.Disconnect.self)
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Refresh: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/financial_connections/accounts"
        \.account
        "refresh"
        HTTP.Header.record(StripeContracts4.FinancialConnections.Accounts.Request.RefreshHeaders.self)
        HTTP.Body.form(StripeContracts4.FinancialConnections.Accounts.Request.Refresh.self)
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Subscribe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/financial_connections/accounts"
        \.account
        "subscribe"
        HTTP.Header.record(StripeContracts4.FinancialConnections.Accounts.Request.SubscribeHeaders.self)
        HTTP.Body.form(StripeContracts4.FinancialConnections.Accounts.Request.Subscribe.self)
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Unsubscribe: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/financial_connections/accounts"
        \.account
        "unsubscribe"
        HTTP.Header.record(StripeContracts4.FinancialConnections.Accounts.Request.UnsubscribeHeaders.self)
        HTTP.Body.form(StripeContracts4.FinancialConnections.Accounts.Request.Unsubscribe.self)
    }
}

extension StripeContracts4.FinancialConnections.Accounts {
    public enum Request {}
}

extension StripeContracts4.FinancialConnections.Accounts.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accountHolder: StripeContracts4.FinancialConnections.Accounts.Request.ListQuery.AccountHolder?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var session: String?
        public var startingAfter: String?

        public init(
            accountHolder: StripeContracts4.FinancialConnections.Accounts.Request.ListQuery.AccountHolder? = nil,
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

extension StripeContracts4.FinancialConnections.Accounts.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request {
    public struct DisconnectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request {
    @Form(keys: .snake)
    public struct Disconnect: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request {
    public struct RefreshHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request {
    @Form(keys: .snake)
    public struct Refresh: Hashable, Sendable, Form.Coded {
        public var features: [StripeContracts4.FinancialConnections.Accounts.Request.Refresh.Features]
        public var expand: [String]?

        public init(features: [StripeContracts4.FinancialConnections.Accounts.Request.Refresh.Features], expand: [String]? = nil) {
            self.features = features
            self.expand = expand
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request {
    public struct SubscribeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request {
    @Form(keys: .snake)
    public struct Subscribe: Hashable, Sendable, Form.Coded {
        public var features: [String]
        public var expand: [String]?

        public init(features: [String], expand: [String]? = nil) {
            self.features = features
            self.expand = expand
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request {
    public struct UnsubscribeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request {
    @Form(keys: .snake)
    public struct Unsubscribe: Hashable, Sendable, Form.Coded {
        public var features: [String]
        public var expand: [String]?

        public init(features: [String], expand: [String]? = nil) {
            self.features = features
            self.expand = expand
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts {
    public enum Reply {}
}

extension StripeContracts4.FinancialConnections.Accounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.FinancialConnectionsAccount]
        public var hasMore: Bool
        public let object: StripeContracts4.FinancialConnections.Accounts.Reply.List.Object
        public var url: String

        public init(data: [Stripe.FinancialConnectionsAccount], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.FinancialConnectionsAccount], hasMore: Bool, object: StripeContracts4.FinancialConnections.Accounts.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request.ListQuery {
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

extension StripeContracts4.FinancialConnections.Accounts.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.FinancialConnections.Accounts.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request.DisconnectHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.FinancialConnections.Accounts.Request.DisconnectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request.RefreshHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.FinancialConnections.Accounts.Request.RefreshHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request.Refresh.Features {
    public var description: String { rawValue }
}

extension StripeContracts4.FinancialConnections.Accounts.Request.Refresh {
    public enum Features: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balance
        case ownership
        case transactions
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request.SubscribeHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.FinancialConnections.Accounts.Request.SubscribeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FinancialConnections.Accounts.Request.UnsubscribeHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.FinancialConnections.Accounts.Request.UnsubscribeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
