public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemsDiscountAmount: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var discount: Stripe.Discount

        public init(amount: Int64, discount: Stripe.Discount) {
            self.amount = amount
            self.discount = discount
        }
    }
}
