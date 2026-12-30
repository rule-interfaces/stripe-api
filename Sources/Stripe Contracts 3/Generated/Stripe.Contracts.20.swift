public import Coder
public import Decimal
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
import JSON_Decimal
public import Stripe_Types

extension StripeContracts3.CreditNotes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            var lines: StripeContracts3.CreditNotes.Preview.Lines { get }
            func get(_ query: StripeContracts3.CreditNotes.Preview.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.CreditNote
        }
    }
}

extension StripeContracts3.CreditNotes.Preview: HTTP.Interface {}

extension StripeContracts3.CreditNotes.Preview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/credit_notes/preview"
        HTTP.Query.form(StripeContracts3.CreditNotes.Preview.Request.GetQuery.self)
    }
}

extension StripeContracts3.CreditNotes.Preview {
    public enum Request {}
}

extension StripeContracts3.CreditNotes.Preview.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var invoice: String
        public var amount: Int64?
        public var creditAmount: Int64?
        public var effectiveAt: Int64?
        public var emailType: StripeContracts3.CreditNotes.Preview.Request.GetQuery.EmailType?
        public var expand: [String]?
        public var lines: [StripeContracts3.CreditNotes.Preview.Request.GetQuery.Lines]?
        public var memo: String?
        public var metadata: [String: String]?
        public var outOfBandAmount: Int64?
        public var reason: StripeContracts3.CreditNotes.Preview.Request.GetQuery.Reason?
        public var refundAmount: Int64?
        public var refunds: [StripeContracts3.CreditNotes.Preview.Request.GetQuery.Refunds]?
        public var shippingCost: StripeContracts3.CreditNotes.Preview.Request.GetQuery.ShippingCost?

        public init(
            invoice: String,
            amount: Int64? = nil,
            creditAmount: Int64? = nil,
            effectiveAt: Int64? = nil,
            emailType: StripeContracts3.CreditNotes.Preview.Request.GetQuery.EmailType? = nil,
            expand: [String]? = nil,
            lines: [StripeContracts3.CreditNotes.Preview.Request.GetQuery.Lines]? = nil,
            memo: String? = nil,
            metadata: [String: String]? = nil,
            outOfBandAmount: Int64? = nil,
            reason: StripeContracts3.CreditNotes.Preview.Request.GetQuery.Reason? = nil,
            refundAmount: Int64? = nil,
            refunds: [StripeContracts3.CreditNotes.Preview.Request.GetQuery.Refunds]? = nil,
            shippingCost: StripeContracts3.CreditNotes.Preview.Request.GetQuery.ShippingCost? = nil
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

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery.EmailType {
    public var description: String { rawValue }
}

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery.Lines.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery.Lines {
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

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery.Lines {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customLineItem = "custom_line_item"
        case invoiceLineItem = "invoice_line_item"
    }
}

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery.Reason {
    public var description: String { rawValue }
}

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery.Refunds.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery.Refunds {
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

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery.Refunds {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paymentRecordRefund = "payment_record_refund"
        case refund
    }
}

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery {
    public enum EmailType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case creditNote = "credit_note"
        case none
    }
}

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery {
    @Form(keys: .snake)
    public struct Lines: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts3.CreditNotes.Preview.Request.GetQuery.Lines.TypeValue
        public var amount: Int64?
        public var description: String?
        public var invoiceLineItem: String?
        public var metadata: [String: String]?
        public var quantity: Int64?
        public var taxAmounts: Stripe.Change<[StripeContracts3.CreditNotes.Preview.Request.GetQuery.Lines.TaxAmounts]>?
        public var taxRates: Stripe.Change<[String]>?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            type: StripeContracts3.CreditNotes.Preview.Request.GetQuery.Lines.TypeValue,
            amount: Int64? = nil,
            description: String? = nil,
            invoiceLineItem: String? = nil,
            metadata: [String: String]? = nil,
            quantity: Int64? = nil,
            taxAmounts: Stripe.Change<[StripeContracts3.CreditNotes.Preview.Request.GetQuery.Lines.TaxAmounts]>? = nil,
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

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery {
    public enum Reason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case duplicate
        case fraudulent
        case orderChange = "order_change"
        case productUnsatisfactory = "product_unsatisfactory"
    }
}

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery {
    @Form(keys: .snake)
    public struct Refunds: Hashable, Sendable, Form.Coded {
        public var amountRefunded: Int64?
        public var paymentRecordRefund: StripeContracts3.CreditNotes.Preview.Request.GetQuery.Refunds.PaymentRecordRefund?
        public var refund: String?
        public var type: StripeContracts3.CreditNotes.Preview.Request.GetQuery.Refunds.TypeValue?

        public init(
            amountRefunded: Int64? = nil,
            paymentRecordRefund: StripeContracts3.CreditNotes.Preview.Request.GetQuery.Refunds.PaymentRecordRefund? = nil,
            refund: String? = nil,
            type: StripeContracts3.CreditNotes.Preview.Request.GetQuery.Refunds.TypeValue? = nil
        ) {
            self.amountRefunded = amountRefunded
            self.paymentRecordRefund = paymentRecordRefund
            self.refund = refund
            self.type = type
        }
    }
}

extension StripeContracts3.CreditNotes.Preview.Request.GetQuery {
    @Form(keys: .snake)
    public struct ShippingCost: Hashable, Sendable, Form.Coded {
        public var shippingRate: String?

        public init(shippingRate: String? = nil) {
            self.shippingRate = shippingRate
        }
    }
}
