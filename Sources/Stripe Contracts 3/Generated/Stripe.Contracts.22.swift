public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
public import JSON_Macros
public import Stripe_Types

extension StripeContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreditNotes: CreditNotes.Interface, Sendable {
        public protocol Interface {
            var preview: StripeContracts3.CreditNotes.Preview { get }
            var lines: StripeContracts3.CreditNotes.Lines { get }
            func list(_ query: StripeContracts3.CreditNotes.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.CreditNotes.Reply.List
            func create(_ headers: StripeContracts3.CreditNotes.Request.CreateHeaders, _ request: StripeContracts3.CreditNotes.Request.Create) async throws(Stripe.Failure) -> Stripe.CreditNote
            func get(creditNote: String, _ query: StripeContracts3.CreditNotes.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.CreditNote
            func update(
                creditNote: String,
                _ headers: StripeContracts3.CreditNotes.Request.UpdateHeaders,
                _ request: StripeContracts3.CreditNotes.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.CreditNote
            func void(
                creditNote: String,
                _ headers: StripeContracts3.CreditNotes.Request.VoidHeaders,
                _ request: StripeContracts3.CreditNotes.Request.Void
            ) async throws(Stripe.Failure) -> Stripe.CreditNote
        }
    }
}

extension StripeContracts3.CreditNotes: HTTP.Interface {}

extension StripeContracts3.CreditNotes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/credit_notes"
        HTTP.Query.form(StripeContracts3.CreditNotes.Request.ListQuery.self)
    }
}

extension StripeContracts3.CreditNotes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/credit_notes"
        HTTP.Header.record(StripeContracts3.CreditNotes.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.CreditNotes.Request.Create.self)
    }
}

extension StripeContracts3.CreditNotes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/credit_notes/preview")
        "v1/credit_notes"
        \.creditNote
        HTTP.Query.form(StripeContracts3.CreditNotes.Request.GetQuery.self)
    }
}

extension StripeContracts3.CreditNotes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/credit_notes"
        \.creditNote
        HTTP.Header.record(StripeContracts3.CreditNotes.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts3.CreditNotes.Request.Update.self)
    }
}

extension StripeContracts3.CreditNotes.Void: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/credit_notes"
        \.creditNote
        "void"
        HTTP.Header.record(StripeContracts3.CreditNotes.Request.VoidHeaders.self)
        HTTP.Body.form(StripeContracts3.CreditNotes.Request.Void.self)
    }
}

extension StripeContracts3.CreditNotes {
    public enum Request {}
}

extension StripeContracts3.CreditNotes.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts3.CreditNotes.Request.ListQuery.Created?
        public var customer: String?
        public var customerAccount: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var invoice: String?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            created: StripeContracts3.CreditNotes.Request.ListQuery.Created? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            invoice: String? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.created = created
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.invoice = invoice
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts3.CreditNotes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.CreditNotes.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var invoice: String
        public var amount: Int64?
        public var creditAmount: Int64?
        public var effectiveAt: Int64?
        public var emailType: StripeContracts3.CreditNotes.Request.Create.EmailType?
        public var expand: [String]?
        public var lines: [StripeContracts3.CreditNotes.Request.Create.Lines]?
        public var memo: String?
        public var metadata: [String: String]?
        public var outOfBandAmount: Int64?
        public var reason: StripeContracts3.CreditNotes.Request.Create.Reason?
        public var refundAmount: Int64?
        public var refunds: [StripeContracts3.CreditNotes.Request.Create.Refunds]?
        public var shippingCost: StripeContracts3.CreditNotes.Request.Create.ShippingCost?

        public init(
            invoice: String,
            amount: Int64? = nil,
            creditAmount: Int64? = nil,
            effectiveAt: Int64? = nil,
            emailType: StripeContracts3.CreditNotes.Request.Create.EmailType? = nil,
            expand: [String]? = nil,
            lines: [StripeContracts3.CreditNotes.Request.Create.Lines]? = nil,
            memo: String? = nil,
            metadata: [String: String]? = nil,
            outOfBandAmount: Int64? = nil,
            reason: StripeContracts3.CreditNotes.Request.Create.Reason? = nil,
            refundAmount: Int64? = nil,
            refunds: [StripeContracts3.CreditNotes.Request.Create.Refunds]? = nil,
            shippingCost: StripeContracts3.CreditNotes.Request.Create.ShippingCost? = nil
        ) {
            self.invoice = invoice
            self.amount = amount
            self.creditAmount = creditAmount
            self.effectiveAt = effectiveAt
            self.emailType = emailType
            self.expand = expand
            self.lines = lines
            self.memo = memo
            self.metadata = metadata
            self.outOfBandAmount = outOfBandAmount
            self.reason = reason
            self.refundAmount = refundAmount
            self.refunds = refunds
            self.shippingCost = shippingCost
        }
    }
}

extension StripeContracts3.CreditNotes.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.CreditNotes.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.CreditNotes.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var memo: String?
        public var metadata: [String: String]?

        public init(expand: [String]? = nil, memo: String? = nil, metadata: [String: String]? = nil) {
            self.expand = expand
            self.memo = memo
            self.metadata = metadata
        }
    }
}

extension StripeContracts3.CreditNotes.Request {
    public struct VoidHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.CreditNotes.Request {
    @Form(keys: .snake)
    public struct Void: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.CreditNotes {
    public enum Reply {}
}

extension StripeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.CreditNote]
        public var hasMore: Bool
        public let object: StripeContracts3.CreditNotes.Reply.List.Object
        public var url: String

        public init(data: [Stripe.CreditNote], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.CreditNote], hasMore: Bool, object: StripeContracts3.CreditNotes.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.CreditNotes.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts3.CreditNotes.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts3.CreditNotes.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts3.CreditNotes.Request.ListQuery.Created {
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

extension StripeContracts3.CreditNotes.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts3.CreditNotes.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts3.CreditNotes.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.CreditNotes.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts3.CreditNotes.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.CreditNotes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.CreditNotes.Request.Create.EmailType {
    public var description: String { rawValue }
}

extension StripeContracts3.CreditNotes.Request.Create.Lines.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.CreditNotes.Request.Create.Lines {
    @Form(keys: .snake)
    public struct TaxAmounts: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var taxRate: String
        public var taxableAmount: Int64

        public init(amount: Int64, taxRate: String, taxableAmount: Int64) {
            self.amount = amount
            self.taxRate = taxRate
            self.taxableAmount = taxableAmount
        }
    }
}

extension StripeContracts3.CreditNotes.Request.Create.Lines {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customLineItem = "custom_line_item"
        case invoiceLineItem = "invoice_line_item"
    }
}

extension StripeContracts3.CreditNotes.Request.Create.Reason {
    public var description: String { rawValue }
}

extension StripeContracts3.CreditNotes.Request.Create.Refunds.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.CreditNotes.Request.Create.Refunds {
    @Form(keys: .snake)
    public struct PaymentRecordRefund: Hashable, Sendable, Form.Coded {
        public var paymentRecord: String
        public var refundGroup: String

        public init(paymentRecord: String, refundGroup: String) {
            self.paymentRecord = paymentRecord
            self.refundGroup = refundGroup
        }
    }
}

extension StripeContracts3.CreditNotes.Request.Create.Refunds {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paymentRecordRefund = "payment_record_refund"
        case refund
    }
}

extension StripeContracts3.CreditNotes.Request.Create {
    public enum EmailType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case creditNote = "credit_note"
        case none
    }
}

extension StripeContracts3.CreditNotes.Request.Create {
    @Form(keys: .snake)
    public struct Lines: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.CreditNotes.Request.Create.Lines.TypeValue
        public var amount: Int64?
        public var description: String?
        public var invoiceLineItem: String?
        public var metadata: [String: String]?
        public var quantity: Int64?
        public var taxAmounts: Stripe.Change<[StripeContracts3.CreditNotes.Request.Create.Lines.TaxAmounts]>?
        public var taxRates: Stripe.Change<[String]>?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            type: StripeContracts3.CreditNotes.Request.Create.Lines.TypeValue,
            amount: Int64? = nil,
            description: String? = nil,
            invoiceLineItem: String? = nil,
            metadata: [String: String]? = nil,
            quantity: Int64? = nil,
            taxAmounts: Stripe.Change<[StripeContracts3.CreditNotes.Request.Create.Lines.TaxAmounts]>? = nil,
            taxRates: Stripe.Change<[String]>? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.type = type
            self.amount = amount
            self.description = description
            self.invoiceLineItem = invoiceLineItem
            self.metadata = metadata
            self.quantity = quantity
            self.taxAmounts = taxAmounts
            self.taxRates = taxRates
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension StripeContracts3.CreditNotes.Request.Create {
    public enum Reason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case duplicate
        case fraudulent
        case orderChange = "order_change"
        case productUnsatisfactory = "product_unsatisfactory"
    }
}

extension StripeContracts3.CreditNotes.Request.Create {
    @Form(keys: .snake)
    public struct Refunds: Hashable, Sendable, Form.Coded {
        public var amountRefunded: Int64?
        public var paymentRecordRefund: StripeContracts3.CreditNotes.Request.Create.Refunds.PaymentRecordRefund?
        public var refund: String?
        public var type: StripeContracts3.CreditNotes.Request.Create.Refunds.TypeValue?

        public init(
            amountRefunded: Int64? = nil,
            paymentRecordRefund: StripeContracts3.CreditNotes.Request.Create.Refunds.PaymentRecordRefund? = nil,
            refund: String? = nil,
            type: StripeContracts3.CreditNotes.Request.Create.Refunds.TypeValue? = nil
        ) {
            self.amountRefunded = amountRefunded
            self.paymentRecordRefund = paymentRecordRefund
            self.refund = refund
            self.type = type
        }
    }
}

extension StripeContracts3.CreditNotes.Request.Create {
    @Form(keys: .snake)
    public struct ShippingCost: Hashable, Sendable, Form.Coded {
        public var shippingRate: String?

        public init(shippingRate: String? = nil) {
            self.shippingRate = shippingRate
        }
    }
}

extension StripeContracts3.CreditNotes.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.CreditNotes.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.CreditNotes.Request.VoidHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.CreditNotes.Request.VoidHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
