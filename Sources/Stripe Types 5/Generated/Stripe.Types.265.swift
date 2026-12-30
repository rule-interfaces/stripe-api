public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsInstallmentOptions: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var plan: Stripe.PaymentMethodDetailsCardInstallmentsPlan?

        public init(enabled: Bool, plan: Stripe.PaymentMethodDetailsCardInstallmentsPlan? = nil) {
            self.enabled = enabled
            self.plan = plan
        }
    }
}
