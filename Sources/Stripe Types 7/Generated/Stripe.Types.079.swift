public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProrationDetails: Hashable, Sendable, JSON.Coded {
        public var discountAmounts: [Stripe.DiscountsResourceDiscountAmount]
        public var creditedItems: Stripe.InvoiceItemProrationCreditedItems?

        public init(discountAmounts: [Stripe.DiscountsResourceDiscountAmount], creditedItems: Stripe.InvoiceItemProrationCreditedItems? = nil) {
            self.discountAmounts = discountAmounts
            self.creditedItems = creditedItems
        }
    }
}
