public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsCardInstallments: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var availablePlans: [Stripe.PaymentMethodDetailsCardInstallmentsPlan]?
        public var plan: Stripe.PaymentMethodDetailsCardInstallmentsPlan?

        public init(enabled: Bool, availablePlans: [Stripe.PaymentMethodDetailsCardInstallmentsPlan]? = nil, plan: Stripe.PaymentMethodDetailsCardInstallmentsPlan? = nil) {
            self.enabled = enabled
            self.availablePlans = availablePlans
            self.plan = plan
        }
    }
}
