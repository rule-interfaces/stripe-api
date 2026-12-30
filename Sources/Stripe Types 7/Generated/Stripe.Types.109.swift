public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodCardGeneratedCard: Hashable, Sendable, JSON.Coded {
        public var charge: String?
        public var paymentMethodDetails: Stripe.CardGeneratedFromPaymentMethodDetails?
        public var setupAttempt: Stripe.Expandable<Stripe.SetupAttempt>?

        @inline(never)
        public init(charge: String? = nil, paymentMethodDetails: Stripe.CardGeneratedFromPaymentMethodDetails? = nil, setupAttempt: Stripe.Expandable<Stripe.SetupAttempt>? = nil) {
            self.charge = charge
            self.paymentMethodDetails = paymentMethodDetails
            self.setupAttempt = setupAttempt
        }
    }
}
