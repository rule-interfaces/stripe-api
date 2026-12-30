public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmationTokensResourcePaymentMethodOptionsResourceCardResourceInstallment: Hashable, Sendable, JSON.Coded {
        public var plan: Stripe.PaymentMethodDetailsCardInstallmentsPlan?

        public init(plan: Stripe.PaymentMethodDetailsCardInstallmentsPlan? = nil) {
            self.plan = plan
        }
    }
}
