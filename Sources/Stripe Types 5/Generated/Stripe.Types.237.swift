public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevolutPayUnderlyingPaymentMethodFundingDetails: Hashable, Sendable, JSON.Coded {
        public var card: Stripe.PaymentMethodDetailsPassthroughCard?
        public var type: String?

        public init(card: Stripe.PaymentMethodDetailsPassthroughCard? = nil, type: String? = nil) {
            self.card = card
            self.type = type
        }
    }
}
