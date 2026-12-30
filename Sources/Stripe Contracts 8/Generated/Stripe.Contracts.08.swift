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
public import Stripe_Types_5

extension StripeContracts8.Tax.Transactions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateFromCalculation: CreateFromCalculation.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts8.Tax.Transactions.CreateFromCalculation.Request.CreateHeaders,
                _ request: StripeContracts8.Tax.Transactions.CreateFromCalculation.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TaxTransaction
        }
    }
}

extension StripeContracts8.Tax.Transactions.CreateFromCalculation: HTTP.Interface {}

extension StripeContracts8.Tax.Transactions.CreateFromCalculation.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tax/transactions/create_from_calculation"
        HTTP.Header.record(StripeContracts8.Tax.Transactions.CreateFromCalculation.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Tax.Transactions.CreateFromCalculation.Request.Create.self)
    }
}

extension StripeContracts8.Tax.Transactions.CreateFromCalculation {
    public enum Request {}
}

extension StripeContracts8.Tax.Transactions.CreateFromCalculation.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Transactions.CreateFromCalculation.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var calculation: String
        public var reference: String
        public var expand: [String]?
        public var metadata: [String: String]?
        public var postedAt: Int64?

        public init(calculation: String, reference: String, expand: [String]? = nil, metadata: [String: String]? = nil, postedAt: Int64? = nil) {
            self.calculation = calculation
            self.reference = reference
            self.expand = expand
            self.metadata = metadata
            self.postedAt = postedAt
        }
    }
}

extension StripeContracts8.Tax.Transactions.CreateFromCalculation.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Tax.Transactions.CreateFromCalculation.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
