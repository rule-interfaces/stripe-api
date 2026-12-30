public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerBalanceResourceCashBalanceTransactionResourceTransferredToBalance: Hashable, Sendable, JSON.Coded {
        public var balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>

        public init(balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>) {
            self.balanceTransaction = balanceTransaction
        }
    }
}
