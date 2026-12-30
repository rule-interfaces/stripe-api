public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_6
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditNote: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var amountShipping: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var customer: Stripe.CreditNote.Customer
        public var discountAmount: Int64
        public var discountAmounts: [Stripe.DiscountsResourceDiscountAmount]
        public var id: String
        public var invoice: Stripe.Expandable<Stripe.Invoice>
        public var lines: Stripe.CreditNote.Lines
        public var livemode: Bool
        public var number: String
        public let object: Stripe.CreditNote.Object
        public var pdf: String
        public var status: Stripe.CreditNote.Status
        public var subtotal: Int64
        public var total: Int64
        public var type: Stripe.CreditNote.TypeValue
        public var customerAccount: String?
        public var customerBalanceTransaction: Stripe.Expandable<Stripe.CustomerBalanceTransaction>?
        public var effectiveAt: Int64?
        public var memo: String?
        public var metadata: [String: String]?
        public var outOfBandAmount: Int64?
        public var postPaymentAmount: Int64?
        public var prePaymentAmount: Int64?
        public var pretaxCreditAmounts: [Stripe.CreditNotesPretaxCreditAmount]?
        public var reason: Stripe.CreditNote.Reason?
        public var refunds: [Stripe.CreditNoteRefund]?
        public var shippingCost: Stripe.InvoicesResourceShippingCost?
        public var subtotalExcludingTax: Int64?
        public var totalExcludingTax: Int64?
        public var totalTaxes: [Stripe.BillingBillResourceInvoicingTaxesTax]?
        public var voidedAt: Int64?

        public init(
            amount: Int64,
            amountShipping: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            customer: Stripe.CreditNote.Customer,
            discountAmount: Int64,
            discountAmounts: [Stripe.DiscountsResourceDiscountAmount],
            id: String,
            invoice: Stripe.Expandable<Stripe.Invoice>,
            lines: Stripe.CreditNote.Lines,
            livemode: Bool,
            number: String,
            pdf: String,
            status: Stripe.CreditNote.Status,
            subtotal: Int64,
            total: Int64,
            type: Stripe.CreditNote.TypeValue,
            customerAccount: String? = nil,
            customerBalanceTransaction: Stripe.Expandable<Stripe.CustomerBalanceTransaction>? = nil,
            effectiveAt: Int64? = nil,
            memo: String? = nil,
            metadata: [String: String]? = nil,
            outOfBandAmount: Int64? = nil,
            postPaymentAmount: Int64? = nil,
            prePaymentAmount: Int64? = nil,
            pretaxCreditAmounts: [Stripe.CreditNotesPretaxCreditAmount]? = nil,
            reason: Stripe.CreditNote.Reason? = nil,
            refunds: [Stripe.CreditNoteRefund]? = nil,
            shippingCost: Stripe.InvoicesResourceShippingCost? = nil,
            subtotalExcludingTax: Int64? = nil,
            totalExcludingTax: Int64? = nil,
            totalTaxes: [Stripe.BillingBillResourceInvoicingTaxesTax]? = nil,
            voidedAt: Int64? = nil
        ) {
            self.amount = amount
            self.amountShipping = amountShipping
            self.created = created
            self.currency = currency
            self.customer = customer
            self.discountAmount = discountAmount
            self.discountAmounts = discountAmounts
            self.id = id
            self.invoice = invoice
            self.lines = lines
            self.livemode = livemode
            self.number = number
            self.pdf = pdf
            self.status = status
            self.subtotal = subtotal
            self.total = total
            self.type = type
            self.customerAccount = customerAccount
            self.customerBalanceTransaction = customerBalanceTransaction
            self.effectiveAt = effectiveAt
            self.memo = memo
            self.metadata = metadata
            self.outOfBandAmount = outOfBandAmount
            self.postPaymentAmount = postPaymentAmount
            self.prePaymentAmount = prePaymentAmount
            self.pretaxCreditAmounts = pretaxCreditAmounts
            self.reason = reason
            self.refunds = refunds
            self.shippingCost = shippingCost
            self.subtotalExcludingTax = subtotalExcludingTax
            self.totalExcludingTax = totalExcludingTax
            self.totalTaxes = totalTaxes
            self.voidedAt = voidedAt
            self.object = .creditNote
        }

        private init(
            amount: Int64,
            amountShipping: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            customer: Stripe.CreditNote.Customer,
            discountAmount: Int64,
            discountAmounts: [Stripe.DiscountsResourceDiscountAmount],
            id: String,
            invoice: Stripe.Expandable<Stripe.Invoice>,
            lines: Stripe.CreditNote.Lines,
            livemode: Bool,
            number: String,
            object: Stripe.CreditNote.Object,
            pdf: String,
            status: Stripe.CreditNote.Status,
            subtotal: Int64,
            total: Int64,
            type: Stripe.CreditNote.TypeValue,
            customerAccount: String?,
            customerBalanceTransaction: Stripe.Expandable<Stripe.CustomerBalanceTransaction>?,
            effectiveAt: Int64?,
            memo: String?,
            metadata: [String: String]?,
            outOfBandAmount: Int64?,
            postPaymentAmount: Int64?,
            prePaymentAmount: Int64?,
            pretaxCreditAmounts: [Stripe.CreditNotesPretaxCreditAmount]?,
            reason: Stripe.CreditNote.Reason?,
            refunds: [Stripe.CreditNoteRefund]?,
            shippingCost: Stripe.InvoicesResourceShippingCost?,
            subtotalExcludingTax: Int64?,
            totalExcludingTax: Int64?,
            totalTaxes: [Stripe.BillingBillResourceInvoicingTaxesTax]?,
            voidedAt: Int64?
        ) {
            self.amount = amount
            self.amountShipping = amountShipping
            self.created = created
            self.currency = currency
            self.customer = customer
            self.discountAmount = discountAmount
            self.discountAmounts = discountAmounts
            self.id = id
            self.invoice = invoice
            self.lines = lines
            self.livemode = livemode
            self.number = number
            self.object = object
            self.pdf = pdf
            self.status = status
            self.subtotal = subtotal
            self.total = total
            self.type = type
            self.customerAccount = customerAccount
            self.customerBalanceTransaction = customerBalanceTransaction
            self.effectiveAt = effectiveAt
            self.memo = memo
            self.metadata = metadata
            self.outOfBandAmount = outOfBandAmount
            self.postPaymentAmount = postPaymentAmount
            self.prePaymentAmount = prePaymentAmount
            self.pretaxCreditAmounts = pretaxCreditAmounts
            self.reason = reason
            self.refunds = refunds
            self.shippingCost = shippingCost
            self.subtotalExcludingTax = subtotalExcludingTax
            self.totalExcludingTax = totalExcludingTax
            self.totalTaxes = totalTaxes
            self.voidedAt = voidedAt
        }
    }
}

extension Stripe.CreditNote.Customer {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("customer") { return .deletedCustomer(try Stripe.DeletedCustomer.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("customer") { return .customer(try Stripe.Customer.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .customer(let value): try Stripe.Customer.coder.json(value)
                case .deletedCustomer(let value): try Stripe.DeletedCustomer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.CreditNote.Lines.Object {
    public var description: String { rawValue }
}

extension Stripe.CreditNote.Lines {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.CreditNote.Object {
    public var description: String { rawValue }
}

extension Stripe.CreditNote.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "duplicate": .duplicate
            case "fraudulent": .fraudulent
            case "order_change": .orderChange
            case "product_unsatisfactory": .productUnsatisfactory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .duplicate: "duplicate"
        case .fraudulent: "fraudulent"
        case .orderChange: "order_change"
        case .productUnsatisfactory: "product_unsatisfactory"
        case .other(let value): value
        }
    }
}

extension Stripe.CreditNote.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "issued": .issued
            case "void": .void
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issued: "issued"
        case .void: "void"
        case .other(let value): value
        }
    }
}

extension Stripe.CreditNote.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mixed": .mixed
            case "post_payment": .postPayment
            case "pre_payment": .prePayment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mixed: "mixed"
        case .postPayment: "post_payment"
        case .prePayment: "pre_payment"
        case .other(let value): value
        }
    }
}

extension Stripe.CreditNote {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.CreditNote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lines: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.CreditNoteLineItem]
        public var hasMore: Bool
        public let object: Stripe.CreditNote.Lines.Object
        public var url: String

        public init(data: [Stripe.CreditNoteLineItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.CreditNoteLineItem], hasMore: Bool, object: Stripe.CreditNote.Lines.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.CreditNote {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case creditNote = "credit_note"
    }
}

extension Stripe.CreditNote {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case duplicate
        case fraudulent
        case orderChange
        case productUnsatisfactory
        case other(String)
    }
}

extension Stripe.CreditNote {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issued
        case void
        case other(String)
    }
}

extension Stripe.CreditNote {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mixed
        case postPayment
        case prePayment
        case other(String)
    }
}
