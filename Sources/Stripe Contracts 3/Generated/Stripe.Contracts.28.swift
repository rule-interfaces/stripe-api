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
public import Stripe_Types_4

extension StripeContracts3.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CashBalance: CashBalance.Interface, Sendable {
        public protocol Interface {
            func get(customer: String, _ query: StripeContracts3.Customers.CashBalance.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.CashBalance
            func update(
                customer: String,
                _ headers: StripeContracts3.Customers.CashBalance.Request.UpdateHeaders,
                _ request: StripeContracts3.Customers.CashBalance.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.CashBalance
        }
    }
}

extension StripeContracts3.Customers.CashBalance: HTTP.Interface {}

extension StripeContracts3.Customers.CashBalance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "cash_balance"
        HTTP.Query.form(StripeContracts3.Customers.CashBalance.Request.GetQuery.self)
    }
}

extension StripeContracts3.Customers.CashBalance.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        \.customer
        "cash_balance"
        HTTP.Header.record(StripeContracts3.Customers.CashBalance.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts3.Customers.CashBalance.Request.Update.self)
    }
}

extension StripeContracts3.Customers.CashBalance {
    public enum Request {}
}

extension StripeContracts3.Customers.CashBalance.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Customers.CashBalance.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.CashBalance.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var settings: StripeContracts3.Customers.CashBalance.Request.Update.Settings?

        public init(expand: [String]? = nil, settings: StripeContracts3.Customers.CashBalance.Request.Update.Settings? = nil) {
            self.expand = expand
            self.settings = settings
        }
    }
}

extension StripeContracts3.Customers.CashBalance.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Customers.CashBalance.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Customers.CashBalance.Request.Update.Settings.ReconciliationMode {
    public var description: String { rawValue }
}

extension StripeContracts3.Customers.CashBalance.Request.Update.Settings {
    public enum ReconciliationMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case manual
        case merchantDefault = "merchant_default"
    }
}

extension StripeContracts3.Customers.CashBalance.Request.Update {
    @Form(keys: .snake)
    public struct Settings: Hashable, Sendable, Form.Coded {
        public var reconciliationMode: StripeContracts3.Customers.CashBalance.Request.Update.Settings.ReconciliationMode?

        public init(reconciliationMode: StripeContracts3.Customers.CashBalance.Request.Update.Settings.ReconciliationMode? = nil) {
            self.reconciliationMode = reconciliationMode
        }
    }
}
