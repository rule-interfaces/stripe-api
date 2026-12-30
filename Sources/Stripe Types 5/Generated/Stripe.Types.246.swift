public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsCustomerBalance: Hashable, Sendable, JSON.Coded {
        public var bankTransfer: Stripe.InvoicePaymentMethodOptionsCustomerBalanceBankTransfer?
        public var fundingType: String?

        public init(bankTransfer: Stripe.InvoicePaymentMethodOptionsCustomerBalanceBankTransfer? = nil, fundingType: String? = nil) {
            self.bankTransfer = bankTransfer
            self.fundingType = fundingType
        }
    }
}
