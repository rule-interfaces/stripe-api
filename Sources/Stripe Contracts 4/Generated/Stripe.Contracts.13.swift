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
import JSON
public import Stripe_Types

extension StripeContracts4.FinancialConnections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts4.FinancialConnections.Sessions.Request.CreateHeaders,
                _ request: StripeContracts4.FinancialConnections.Sessions.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsSession
            func get(session: String, _ query: StripeContracts4.FinancialConnections.Sessions.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsSession
        }
    }
}

extension StripeContracts4.FinancialConnections.Sessions: HTTP.Interface {}

extension StripeContracts4.FinancialConnections.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/financial_connections/sessions"
        HTTP.Header.record(StripeContracts4.FinancialConnections.Sessions.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts4.FinancialConnections.Sessions.Request.Create.self)
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/financial_connections/sessions"
        \.session
        HTTP.Query.form(StripeContracts4.FinancialConnections.Sessions.Request.GetQuery.self)
    }
}

extension StripeContracts4.FinancialConnections.Sessions {
    public enum Request {}
}

extension StripeContracts4.FinancialConnections.Sessions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var accountHolder: StripeContracts4.FinancialConnections.Sessions.Request.Create.AccountHolder
        public var permissions: [StripeContracts4.FinancialConnections.Sessions.Request.Create.Permissions]
        public var expand: [String]?
        public var filters: StripeContracts4.FinancialConnections.Sessions.Request.Create.Filters?
        public var limits: StripeContracts4.FinancialConnections.Sessions.Request.Create.Limits?
        public var manualEntry: StripeContracts4.FinancialConnections.Sessions.Request.Create.ManualEntry?
        public var prefetch: [StripeContracts4.FinancialConnections.Sessions.Request.Create.Prefetch]?
        public var returnUrl: String?

        public init(
            accountHolder: StripeContracts4.FinancialConnections.Sessions.Request.Create.AccountHolder,
            permissions: [StripeContracts4.FinancialConnections.Sessions.Request.Create.Permissions],
            expand: [String]? = nil,
            filters: StripeContracts4.FinancialConnections.Sessions.Request.Create.Filters? = nil,
            limits: StripeContracts4.FinancialConnections.Sessions.Request.Create.Limits? = nil,
            manualEntry: StripeContracts4.FinancialConnections.Sessions.Request.Create.ManualEntry? = nil,
            prefetch: [StripeContracts4.FinancialConnections.Sessions.Request.Create.Prefetch]? = nil,
            returnUrl: String? = nil
        ) {
            self.accountHolder = accountHolder
            self.permissions = permissions
            self.expand = expand
            self.filters = filters
            self.limits = limits
            self.manualEntry = manualEntry
            self.prefetch = prefetch
            self.returnUrl = returnUrl
        }
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create.AccountHolder.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create.AccountHolder {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case customer
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create.Filters.AccountSubcategories {
    public var description: String { rawValue }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create.Filters.RequirePaymentMethodSupport {
    public var description: String { rawValue }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create.Filters {
    public enum AccountSubcategories: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case creditCard = "credit_card"
        case lineOfCredit = "line_of_credit"
        case mortgage
        case savings
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create.Filters {
    public enum RequirePaymentMethodSupport: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case atLeastOne = "at_least_one"
        case none
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create.ManualEntry.Mode {
    public var description: String { rawValue }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create.ManualEntry {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case disabled
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create.Permissions {
    public var description: String { rawValue }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create.Prefetch {
    public var description: String { rawValue }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct AccountHolder: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.FinancialConnections.Sessions.Request.Create.AccountHolder.TypeValue
        public var account: String?
        public var customer: String?
        public var customerAccount: String?

        public init(type: StripeContracts4.FinancialConnections.Sessions.Request.Create.AccountHolder.TypeValue, account: String? = nil, customer: String? = nil, customerAccount: String? = nil) {
            self.type = type
            self.account = account
            self.customer = customer
            self.customerAccount = customerAccount
        }
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct Filters: Hashable, Sendable, Form.Coded {
        public var accountSubcategories: [StripeContracts4.FinancialConnections.Sessions.Request.Create.Filters.AccountSubcategories]?
        public var country: String?
        public var requirePaymentMethodSupport: StripeContracts4.FinancialConnections.Sessions.Request.Create.Filters.RequirePaymentMethodSupport?

        public init(
            accountSubcategories: [StripeContracts4.FinancialConnections.Sessions.Request.Create.Filters.AccountSubcategories]? = nil,
            country: String? = nil,
            requirePaymentMethodSupport: StripeContracts4.FinancialConnections.Sessions.Request.Create.Filters.RequirePaymentMethodSupport? = nil
        ) {
            self.accountSubcategories = accountSubcategories
            self.country = country
            self.requirePaymentMethodSupport = requirePaymentMethodSupport
        }
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct Limits: Hashable, Sendable, Form.Coded {
        public var accounts: Stripe.Change<Int64>

        public init(accounts: Stripe.Change<Int64>) {
            self.accounts = accounts
        }
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create {
    @Form(keys: .snake)
    public struct ManualEntry: Hashable, Sendable, Form.Coded {
        public var mode: StripeContracts4.FinancialConnections.Sessions.Request.Create.ManualEntry.Mode?

        public init(mode: StripeContracts4.FinancialConnections.Sessions.Request.Create.ManualEntry.Mode? = nil) {
            self.mode = mode
        }
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod = "payment_method"
        case transactions
    }
}

extension StripeContracts4.FinancialConnections.Sessions.Request.Create {
    public enum Prefetch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case balances
        case ownership
        case transactions
    }
}
