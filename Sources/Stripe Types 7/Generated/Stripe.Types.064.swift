public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerBalanceResourceCashBalanceTransactionResourceAdjustedForOverdraft: Hashable, Sendable, JSON.Coded {
        public var balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>
        public var linkedTransaction: Stripe.Expandable<Stripe.CustomerCashBalanceTransaction>

        public init(balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>, linkedTransaction: Stripe.Expandable<Stripe.CustomerCashBalanceTransaction>) {
            self.balanceTransaction = balanceTransaction
            self.linkedTransaction = linkedTransaction
        }
    }
}
