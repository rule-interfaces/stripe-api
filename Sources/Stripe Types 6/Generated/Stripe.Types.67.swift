public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoicingPricingPricingPriceDetails: Hashable, Sendable, JSON.Coded {
        public var price: Stripe.Expandable<Stripe.Price>
        public var product: String

        public init(price: Stripe.Expandable<Stripe.Price>, product: String) {
            self.price = price
            self.product = product
        }
    }
}
