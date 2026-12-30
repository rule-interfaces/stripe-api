public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutCustomerBalancePaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var bankTransfer: Stripe.CheckoutCustomerBalanceBankTransferPaymentMethodOptions?
        public var fundingType: String?
        public var setupFutureUsage: String?

        public init(bankTransfer: Stripe.CheckoutCustomerBalanceBankTransferPaymentMethodOptions? = nil, fundingType: String? = nil, setupFutureUsage: String? = nil) {
            self.bankTransfer = bankTransfer
            self.fundingType = fundingType
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
