public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodConfigResourcePaymentMethodProperties: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var displayPreference: Stripe.PaymentMethodConfigResourceDisplayPreference

        public init(available: Bool, displayPreference: Stripe.PaymentMethodConfigResourceDisplayPreference) {
            self.available = available
            self.displayPreference = displayPreference
        }
    }
}
