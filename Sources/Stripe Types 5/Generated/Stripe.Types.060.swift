public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceOrder: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var email: String?
        public var items: [Stripe.SourceOrderItem]?
        public var shipping: Stripe.Shipping?

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, email: String? = nil, items: [Stripe.SourceOrderItem]? = nil, shipping: Stripe.Shipping? = nil) {
            self.amount = amount
            self.currency = currency
            self.email = email
            self.items = items
            self.shipping = shipping
        }
    }
}
