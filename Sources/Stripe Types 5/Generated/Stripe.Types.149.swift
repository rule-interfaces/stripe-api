public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoicingTaxesTaxRateDetails: Hashable, Sendable, JSON.Coded {
        public var taxRate: Stripe.Expandable<Stripe.TaxRate>

        public init(taxRate: Stripe.Expandable<Stripe.TaxRate>) {
            self.taxRate = taxRate
        }
    }
}
