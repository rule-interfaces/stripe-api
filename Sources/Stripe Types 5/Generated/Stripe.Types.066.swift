public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodKlarna: Hashable, Sendable, JSON.Coded {
        public var dob: Stripe.PaymentFlowsPrivatePaymentMethodsKlarnaDob?

        public init(dob: Stripe.PaymentFlowsPrivatePaymentMethodsKlarnaDob? = nil) {
            self.dob = dob
        }
    }
}
