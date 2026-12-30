public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InvoicePayments: InvoicePayments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts4.InvoicePayments.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.InvoicePayments.Reply.List
            func get(invoicePayment: String, _ query: StripeContracts4.InvoicePayments.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.InvoicePayment
        }
    }
}

extension StripeContracts4.InvoicePayments: HTTP.Interface {}

extension StripeContracts4.InvoicePayments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/invoice_payments"
        HTTP.Query.form(StripeContracts4.InvoicePayments.Request.ListQuery.self)
    }
}

extension StripeContracts4.InvoicePayments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/invoice_payments"
        \.invoicePayment
        HTTP.Query.form(StripeContracts4.InvoicePayments.Request.GetQuery.self)
    }
}

extension StripeContracts4.InvoicePayments {
    public enum Request {}
}

extension StripeContracts4.InvoicePayments.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts4.InvoicePayments.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var invoice: String?
        public var limit: Int64?
        public var payment: StripeContracts4.InvoicePayments.Request.ListQuery.Payment?
        public var startingAfter: String?
        public var status: StripeContracts4.InvoicePayments.Request.ListQuery.Status?

        public init(
            created: StripeContracts4.InvoicePayments.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            invoice: String? = nil,
            limit: Int64? = nil,
            payment: StripeContracts4.InvoicePayments.Request.ListQuery.Payment? = nil,
            startingAfter: String? = nil,
            status: StripeContracts4.InvoicePayments.Request.ListQuery.Status? = nil
        ) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.invoice = invoice
            self.limit = limit
            self.payment = payment
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts4.InvoicePayments.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.InvoicePayments {
    public enum Reply {}
}

extension StripeContracts4.InvoicePayments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.InvoicePayment]
        public var hasMore: Bool
        public let object: StripeContracts4.InvoicePayments.Reply.List.Object
        public var url: String

        public init(data: [Stripe.InvoicePayment], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.InvoicePayment], hasMore: Bool, object: StripeContracts4.InvoicePayments.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.InvoicePayments.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts4.InvoicePayments.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts4.InvoicePayments.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts4.InvoicePayments.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts4.InvoicePayments.Request.ListQuery.Payment.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts4.InvoicePayments.Request.ListQuery.Payment {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paymentIntent = "payment_intent"
        case paymentRecord = "payment_record"
    }
}

extension StripeContracts4.InvoicePayments.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts4.InvoicePayments.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts4.InvoicePayments.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts4.InvoicePayments.Request.ListQuery {
    @Form(keys: .snake)
    public struct Payment: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts4.InvoicePayments.Request.ListQuery.Payment.TypeValue
        public var paymentIntent: String?
        public var paymentRecord: String?

        public init(type: StripeContracts4.InvoicePayments.Request.ListQuery.Payment.TypeValue, paymentIntent: String? = nil, paymentRecord: String? = nil) {
            self.type = type
            self.paymentIntent = paymentIntent
            self.paymentRecord = paymentRecord
        }
    }
}

extension StripeContracts4.InvoicePayments.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case open
        case paid
    }
}

extension StripeContracts4.InvoicePayments.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.InvoicePayments.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
