public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsKonbini: Hashable, Sendable, JSON.Coded {
        public var store: Stripe.PaymentFlowsPrivatePaymentMethodsKonbiniDetailsResourceStore?

        public init(store: Stripe.PaymentFlowsPrivatePaymentMethodsKonbiniDetailsResourceStore? = nil) {
            self.store = store
        }
    }
}
