public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditNoteLineItem: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var discountAmount: Int64
        public var discountAmounts: [Stripe.DiscountsResourceDiscountAmount]
        public var id: String
        public var livemode: Bool
        public let object: Stripe.CreditNoteLineItem.Object
        public var taxRates: [Stripe.TaxRate]
        public var type: Stripe.CreditNoteLineItem.TypeValue
        public var description: String?
        public var invoiceLineItem: String?
        public var metadata: [String: String]?
        public var pretaxCreditAmounts: [Stripe.CreditNotesPretaxCreditAmount]?
        public var quantity: Int64?
        public var taxes: [Stripe.BillingBillResourceInvoicingTaxesTax]?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            amount: Int64,
            discountAmount: Int64,
            discountAmounts: [Stripe.DiscountsResourceDiscountAmount],
            id: String,
            livemode: Bool,
            taxRates: [Stripe.TaxRate],
            type: Stripe.CreditNoteLineItem.TypeValue,
            description: String? = nil,
            invoiceLineItem: String? = nil,
            metadata: [String: String]? = nil,
            pretaxCreditAmounts: [Stripe.CreditNotesPretaxCreditAmount]? = nil,
            quantity: Int64? = nil,
            taxes: [Stripe.BillingBillResourceInvoicingTaxesTax]? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.amount = amount
            self.discountAmount = discountAmount
            self.discountAmounts = discountAmounts
            self.id = id
            self.livemode = livemode
            self.taxRates = taxRates
            self.type = type
            self.description = description
            self.invoiceLineItem = invoiceLineItem
            self.metadata = metadata
            self.pretaxCreditAmounts = pretaxCreditAmounts
            self.quantity = quantity
            self.taxes = taxes
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
            self.object = .creditNoteLineItem
        }

        private init(
            amount: Int64,
            discountAmount: Int64,
            discountAmounts: [Stripe.DiscountsResourceDiscountAmount],
            id: String,
            livemode: Bool,
            object: Stripe.CreditNoteLineItem.Object,
            taxRates: [Stripe.TaxRate],
            type: Stripe.CreditNoteLineItem.TypeValue,
            description: String?,
            invoiceLineItem: String?,
            metadata: [String: String]?,
            pretaxCreditAmounts: [Stripe.CreditNotesPretaxCreditAmount]?,
            quantity: Int64?,
            taxes: [Stripe.BillingBillResourceInvoicingTaxesTax]?,
            unitAmount: Int64?,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        ) {
            self.amount = amount
            self.discountAmount = discountAmount
            self.discountAmounts = discountAmounts
            self.id = id
            self.livemode = livemode
            self.object = object
            self.taxRates = taxRates
            self.type = type
            self.description = description
            self.invoiceLineItem = invoiceLineItem
            self.metadata = metadata
            self.pretaxCreditAmounts = pretaxCreditAmounts
            self.quantity = quantity
            self.taxes = taxes
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension Stripe.CreditNoteLineItem.Object {
    public var description: String { rawValue }
}

extension Stripe.CreditNoteLineItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom_line_item": .customLineItem
            case "invoice_line_item": .invoiceLineItem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customLineItem: "custom_line_item"
        case .invoiceLineItem: "invoice_line_item"
        case .other(let value): value
        }
    }
}

extension Stripe.CreditNoteLineItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case creditNoteLineItem = "credit_note_line_item"
    }
}

extension Stripe.CreditNoteLineItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customLineItem
        case invoiceLineItem
        case other(String)
    }
}
