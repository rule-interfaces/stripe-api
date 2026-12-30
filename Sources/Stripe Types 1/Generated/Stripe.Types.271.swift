public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditedItemsInvoiceLineItems: Hashable, Sendable, JSON.Coded {
        public var invoice: String
        public var invoiceLineItems: [String]

        public init(invoice: String, invoiceLineItems: [String]) {
            self.invoice = invoice
            self.invoiceLineItems = invoiceLineItems
        }
    }
}
