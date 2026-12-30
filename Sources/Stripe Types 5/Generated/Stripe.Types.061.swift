public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerBalanceResourceCashBalanceTransactionResourceFundedTransaction: Hashable, Sendable, JSON.Coded {
        public var bankTransfer: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransfer

        public init(bankTransfer: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransfer) {
            self.bankTransfer = bankTransfer
        }
    }
}
