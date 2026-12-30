public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoicingLinesCommonProrationDetails: Hashable, Sendable, JSON.Coded {
        public var creditedItems: Stripe.BillingBillResourceInvoicingLinesCommonCreditedItems?

        public init(creditedItems: Stripe.BillingBillResourceInvoicingLinesCommonCreditedItems? = nil) {
            self.creditedItems = creditedItems
        }
    }
}
