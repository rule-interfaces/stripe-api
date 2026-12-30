public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupAttemptPaymentMethodDetailsCardPresent: Hashable, Sendable, JSON.Coded {
        public var generatedCard: Stripe.Expandable<Stripe.PaymentMethod>?
        public var offline: Stripe.PaymentMethodDetailsCardPresentOffline?

        public init(generatedCard: Stripe.Expandable<Stripe.PaymentMethod>? = nil, offline: Stripe.PaymentMethodDetailsCardPresentOffline? = nil) {
            self.generatedCard = generatedCard
            self.offline = offline
        }
    }
}
