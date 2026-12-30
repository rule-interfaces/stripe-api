public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePayment: Hashable, Sendable, JSON.Coded {
        public var amountRequested: Int64
        public var created: Int64
        public var currency: String
        public var id: String
        public var invoice: Stripe.InvoicePayment.Invoice
        public var isDefault: Bool
        public var livemode: Bool
        public let object: Stripe.InvoicePayment.Object
        public var payment: Stripe.InvoicesPaymentsInvoicePaymentAssociatedPayment
        public var status: String
        public var statusTransitions: Stripe.InvoicesPaymentsInvoicePaymentStatusTransitions
        public var amountPaid: Int64?

        public init(
            amountRequested: Int64,
            created: Int64,
            currency: String,
            id: String,
            invoice: Stripe.InvoicePayment.Invoice,
            isDefault: Bool,
            livemode: Bool,
            payment: Stripe.InvoicesPaymentsInvoicePaymentAssociatedPayment,
            status: String,
            statusTransitions: Stripe.InvoicesPaymentsInvoicePaymentStatusTransitions,
            amountPaid: Int64? = nil
        ) {
            self.amountRequested = amountRequested
            self.created = created
            self.currency = currency
            self.id = id
            self.invoice = invoice
            self.isDefault = isDefault
            self.livemode = livemode
            self.payment = payment
            self.status = status
            self.statusTransitions = statusTransitions
            self.amountPaid = amountPaid
            self.object = .invoicePayment
        }

        private init(
            amountRequested: Int64,
            created: Int64,
            currency: String,
            id: String,
            invoice: Stripe.InvoicePayment.Invoice,
            isDefault: Bool,
            livemode: Bool,
            object: Stripe.InvoicePayment.Object,
            payment: Stripe.InvoicesPaymentsInvoicePaymentAssociatedPayment,
            status: String,
            statusTransitions: Stripe.InvoicesPaymentsInvoicePaymentStatusTransitions,
            amountPaid: Int64?
        ) {
            self.amountRequested = amountRequested
            self.created = created
            self.currency = currency
            self.id = id
            self.invoice = invoice
            self.isDefault = isDefault
            self.livemode = livemode
            self.object = object
            self.payment = payment
            self.status = status
            self.statusTransitions = statusTransitions
            self.amountPaid = amountPaid
        }
    }
}

extension Stripe.InvoicePayment.Invoice {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("invoice") { return .deletedInvoice(try Stripe.DeletedInvoice.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("invoice") { return .invoice(try Stripe.Invoice.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .invoice(let value): try Stripe.Invoice.coder.json(value)
                case .deletedInvoice(let value): try Stripe.DeletedInvoice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.InvoicePayment.Object {
    public var description: String { rawValue }
}

extension Stripe.InvoicePayment {
    public enum Invoice: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case invoice(Stripe.Invoice)
        indirect case deletedInvoice(Stripe.DeletedInvoice)
        case other(JSON)
    }
}

extension Stripe.InvoicePayment {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invoicePayment = "invoice_payment"
    }
}
