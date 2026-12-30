public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionAfterExpiration: Hashable, Sendable, JSON.Coded {
        public var recovery: Stripe.PaymentPagesCheckoutSessionAfterExpirationRecovery?

        public init(recovery: Stripe.PaymentPagesCheckoutSessionAfterExpirationRecovery? = nil) {
            self.recovery = recovery
        }
    }
}
