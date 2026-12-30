public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerBalanceResourceCashBalanceTransactionResourceUnappliedFromPaymentTransaction: Hashable, Sendable, JSON.Coded {
        public var paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>

        public init(paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>) {
            self.paymentIntent = paymentIntent
        }
    }
}
