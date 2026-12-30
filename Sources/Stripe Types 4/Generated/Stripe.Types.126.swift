public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardMandatePaymentMethodDetails: Hashable, Sendable, JSON.Coded {
        public var india: Stripe.CardMandatePaymentMethodDetailsIndia?

        public init(india: Stripe.CardMandatePaymentMethodDetailsIndia? = nil) {
            self.india = india
        }
    }
}
