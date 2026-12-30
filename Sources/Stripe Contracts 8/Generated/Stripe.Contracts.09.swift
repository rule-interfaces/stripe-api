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
    public struct CreateReversal: CreateReversal.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StripeContracts8.Tax.Transactions.CreateReversal.Request.CreateHeaders,
                _ request: StripeContracts8.Tax.Transactions.CreateReversal.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.TaxTransaction
        }
    }
}

extension StripeContracts8.Tax.Transactions.CreateReversal: HTTP.Interface {}

extension StripeContracts8.Tax.Transactions.CreateReversal.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tax/transactions/create_reversal"
        HTTP.Header.record(StripeContracts8.Tax.Transactions.CreateReversal.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts8.Tax.Transactions.CreateReversal.Request.Create.self)
    }
}

extension StripeContracts8.Tax.Transactions.CreateReversal {
    public enum Request {}
}

extension StripeContracts8.Tax.Transactions.CreateReversal.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Transactions.CreateReversal.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var mode: StripeContracts8.Tax.Transactions.CreateReversal.Request.Create.Mode
        public var originalTransaction: String
        public var reference: String
        public var expand: [String]?
        public var flatAmount: Int64?
        public var lineItems: [StripeContracts8.Tax.Transactions.CreateReversal.Request.Create.LineItems]?
        public var metadata: [String: String]?
        public var shippingCost: StripeContracts8.Tax.Transactions.CreateReversal.Request.Create.ShippingCost?

        public init(
            mode: StripeContracts8.Tax.Transactions.CreateReversal.Request.Create.Mode,
            originalTransaction: String,
            reference: String,
            expand: [String]? = nil,
            flatAmount: Int64? = nil,
            lineItems: [StripeContracts8.Tax.Transactions.CreateReversal.Request.Create.LineItems]? = nil,
            metadata: [String: String]? = nil,
            shippingCost: StripeContracts8.Tax.Transactions.CreateReversal.Request.Create.ShippingCost? = nil
        ) {
            self.mode = mode
            self.originalTransaction = originalTransaction
            self.reference = reference
            self.expand = expand
            self.flatAmount = flatAmount
            self.lineItems = lineItems
            self.metadata = metadata
            self.shippingCost = shippingCost
        }
    }
}

extension StripeContracts8.Tax.Transactions.CreateReversal.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts8.Tax.Transactions.CreateReversal.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts8.Tax.Transactions.CreateReversal.Request.Create.Mode {
    public var description: String { rawValue }
}

extension StripeContracts8.Tax.Transactions.CreateReversal.Request.Create {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var amountTax: Int64
        public var originalLineItem: String
        public var reference: String
        public var metadata: [String: String]?
        public var quantity: Int64?

        public init(amount: Int64, amountTax: Int64, originalLineItem: String, reference: String, metadata: [String: String]? = nil, quantity: Int64? = nil) {
            self.amount = amount
            self.amountTax = amountTax
            self.originalLineItem = originalLineItem
            self.reference = reference
            self.metadata = metadata
            self.quantity = quantity
        }
    }
}

extension StripeContracts8.Tax.Transactions.CreateReversal.Request.Create {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case partial
    }
}

extension StripeContracts8.Tax.Transactions.CreateReversal.Request.Create {
    @Form(keys: .snake)
    public struct ShippingCost: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var amountTax: Int64

        public init(amount: Int64, amountTax: Int64) {
            self.amount = amount
            self.amountTax = amountTax
        }
    }
}
