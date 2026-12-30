public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerBalanceResourceCashBalanceTransactionResourceRefundedFromPaymentTransaction: Hashable, Sendable, JSON.Coded {
        public var refund: Stripe.Expandable<Stripe.Refund>

        public init(refund: Stripe.Expandable<Stripe.Refund>) {
            self.refund = refund
        }
    }
}
