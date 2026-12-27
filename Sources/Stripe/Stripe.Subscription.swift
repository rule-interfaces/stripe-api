import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Subscription: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Subscription>
        public var metadata: [String: String]?
        public var status: Status?
        public var customer: Stripe.Expandable<Stripe.Customer>?
        public var items: Items?
        @Named("cancel_at_period_end")
        public var willCancel: Bool? = nil
        public var discounts: [Stripe.Expandable<Stripe.Discount>]?
        public var created: Int64?
        public var latestInvoice: Stripe.Expandable<Stripe.Invoice>?
    }
}

extension Stripe.Subscription {
    public var quantity: Cardinal? {
        get throws(Cardinal.Error) {
            guard let items, !items.data.isEmpty else { return nil }
            var sum = Cardinal.zero
            for quantity in items.data.lazy.compactMap(\.quantity) { sum = try sum.add.exact(quantity) }
            return sum
        }
    }

    public var periodEnd: Int64? {
        items?.data.compactMap(\.currentPeriodEnd).max()
    }
}
