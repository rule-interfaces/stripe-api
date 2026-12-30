public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourcePaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var card: Stripe.PaymentLinksResourceCardPaymentMethodOptions?

        public init(card: Stripe.PaymentLinksResourceCardPaymentMethodOptions? = nil) {
            self.card = card
        }
    }
}
