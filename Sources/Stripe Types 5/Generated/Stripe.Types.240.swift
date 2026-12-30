public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardGeneratedFromPaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var cardPresent: Stripe.PaymentMethodDetailsCardPresent?

        public init(type: String, cardPresent: Stripe.PaymentMethodDetailsCardPresent? = nil) {
            self.type = type
            self.cardPresent = cardPresent
        }
    }
}
