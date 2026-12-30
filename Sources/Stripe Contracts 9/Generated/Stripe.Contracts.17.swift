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
public import Stripe_Types_7

extension StripeContracts9.TestHelpers.Issuing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            var createForceCapture: StripeContracts9.TestHelpers.Issuing.Transactions.CreateForceCapture { get }
            var createUnlinkedRefund: StripeContracts9.TestHelpers.Issuing.Transactions.CreateUnlinkedRefund { get }
            func refund(
                transaction: String,
                _ headers: StripeContracts9.TestHelpers.Issuing.Transactions.Request.RefundHeaders,
                _ request: StripeContracts9.TestHelpers.Issuing.Transactions.Request.Refund
            ) async throws(Stripe.Failure) -> Stripe.IssuingTransaction
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Transactions: HTTP.Interface {}

extension StripeContracts9.TestHelpers.Issuing.Transactions.Refund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/test_helpers/issuing/transactions"
        \.transaction
        "refund"
        HTTP.Header.record(StripeContracts9.TestHelpers.Issuing.Transactions.Request.RefundHeaders.self)
        HTTP.Body.form(StripeContracts9.TestHelpers.Issuing.Transactions.Request.Refund.self)
    }
}

extension StripeContracts9.TestHelpers.Issuing.Transactions {
    public enum Request {}
}

extension StripeContracts9.TestHelpers.Issuing.Transactions.Request {
    public struct RefundHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Transactions.Request {
    @Form(keys: .snake)
    public struct Refund: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var refundAmount: Int64?

        public init(expand: [String]? = nil, refundAmount: Int64? = nil) {
            self.expand = expand
            self.refundAmount = refundAmount
        }
    }
}

extension StripeContracts9.TestHelpers.Issuing.Transactions.Request.RefundHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts9.TestHelpers.Issuing.Transactions.Request.RefundHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
