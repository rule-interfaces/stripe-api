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
import JSON
import JSON_ISO_4217
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts9.TestHelpers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customers: Customers.Interface, Sendable {
        public protocol Interface {
            func fundCashBalance(
                customer: String,
                _ headers: StripeContracts9.TestHelpers.Customers.Request.FundCashBalanceHeaders,
                _ request: StripeContracts9.TestHelpers.Customers.Request.FundCashBalance
            ) async throws(Stripe.Failure) -> Stripe.CustomerCashBalanceTransaction
        }
    }
}

extension StripeContracts9.TestHelpers.Customers: HTTP.Interface {}

extension StripeContracts9.TestHelpers.Customers.FundCashBalance: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/customers"
        \.customer
        "fund_cash_balance"
        HTTP.Header.record(StripeContracts9.TestHelpers.Customers.Request.FundCashBalanceHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Customers.Request.FundCashBalance.self)
    }
}

extension StripeContracts9.TestHelpers.Customers {
    public enum Request {}
}

extension StripeContracts9.TestHelpers.Customers.Request {
    public struct FundCashBalanceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Customers.Request {
    @Form(keys: .snake)
    public struct FundCashBalance: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var expand: [String]?
        public var reference: String?

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, expand: [String]? = nil, reference: String? = nil) {
            self.amount = amount
            self.currency = currency
            self.expand = expand
            self.reference = reference
        }
    }
}

extension StripeContracts9.TestHelpers.Customers.Request.FundCashBalanceHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Customers.Request.FundCashBalanceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
