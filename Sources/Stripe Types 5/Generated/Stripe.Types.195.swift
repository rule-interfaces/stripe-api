public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentCardProcessing: Hashable, Sendable, JSON.Coded {
        public var customerNotification: Stripe.PaymentIntentProcessingCustomerNotification?

        public init(customerNotification: Stripe.PaymentIntentProcessingCustomerNotification? = nil) {
            self.customerNotification = customerNotification
        }
    }
}
