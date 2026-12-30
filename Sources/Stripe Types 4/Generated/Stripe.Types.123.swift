public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceItemProrationCreditedItems: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.InvoiceItemProrationCreditedItems.TypeValue
        public var invoiceItem: String?
        public var invoiceLineItemDetails: Stripe.CreditedItemsInvoiceLineItems?

        public init(type: Stripe.InvoiceItemProrationCreditedItems.TypeValue, invoiceItem: String? = nil, invoiceLineItemDetails: Stripe.CreditedItemsInvoiceLineItems? = nil) {
            self.type = type
            self.invoiceItem = invoiceItem
            self.invoiceLineItemDetails = invoiceLineItemDetails
        }
    }
}

extension Stripe.InvoiceItemProrationCreditedItems.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invoice_item": .invoiceItem
            case "invoice_line_items": .invoiceLineItems
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoiceItem: "invoice_item"
        case .invoiceLineItems: "invoice_line_items"
        case .other(let value): value
        }
    }
}

extension Stripe.InvoiceItemProrationCreditedItems {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoiceItem
        case invoiceLineItems
        case other(String)
    }
}
