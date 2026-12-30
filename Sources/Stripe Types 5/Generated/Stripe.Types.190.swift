public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsCustomerBalance: Hashable, Sendable, JSON.Coded {
        public var bankTransfer: Stripe.PaymentMethodOptionsCustomerBalanceBankTransfer?
        public var fundingType: String?
        public var setupFutureUsage: String?

        public init(bankTransfer: Stripe.PaymentMethodOptionsCustomerBalanceBankTransfer? = nil, fundingType: String? = nil, setupFutureUsage: String? = nil) {
            self.bankTransfer = bankTransfer
            self.fundingType = fundingType
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
