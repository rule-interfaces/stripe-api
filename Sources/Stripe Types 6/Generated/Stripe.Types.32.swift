public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmationTokensResourcePaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var card: Stripe.ConfirmationTokensResourcePaymentMethodOptionsResourceCard?

        public init(card: Stripe.ConfirmationTokensResourcePaymentMethodOptionsResourceCard? = nil) {
            self.card = card
        }
    }
}
