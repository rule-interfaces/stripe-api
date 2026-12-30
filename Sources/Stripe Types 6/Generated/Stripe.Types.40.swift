public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoicingLinesParentsInvoiceLineItemParent: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.BillingBillResourceInvoicingLinesParentsInvoiceLineItemParent.TypeValue
        public var invoiceItemDetails: Stripe.BillingBillResourceInvoicingLinesParentsInvoiceLineItemInvoiceItemParent?
        public var subscriptionItemDetails: Stripe.BillingBillResourceInvoicingLinesParentsInvoiceLineItemSubscriptionItemParent?

        public init(
            type: Stripe.BillingBillResourceInvoicingLinesParentsInvoiceLineItemParent.TypeValue,
            invoiceItemDetails: Stripe.BillingBillResourceInvoicingLinesParentsInvoiceLineItemInvoiceItemParent? = nil,
            subscriptionItemDetails: Stripe.BillingBillResourceInvoicingLinesParentsInvoiceLineItemSubscriptionItemParent? = nil
        ) {
            self.type = type
            self.invoiceItemDetails = invoiceItemDetails
            self.subscriptionItemDetails = subscriptionItemDetails
        }
    }
}

extension Stripe.BillingBillResourceInvoicingLinesParentsInvoiceLineItemParent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invoice_item_details": .invoiceItemDetails
            case "subscription_item_details": .subscriptionItemDetails
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoiceItemDetails: "invoice_item_details"
        case .subscriptionItemDetails: "subscription_item_details"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingBillResourceInvoicingLinesParentsInvoiceLineItemParent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoiceItemDetails
        case subscriptionItemDetails
        case other(String)
    }
}
