public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsCustomerBalanceBankTransfer: Hashable, Sendable, JSON.Coded {
        public var euBankTransfer: Stripe.InvoicePaymentMethodOptionsCustomerBalanceBankTransferEuBankTransfer?
        public var type: String?

        public init(euBankTransfer: Stripe.InvoicePaymentMethodOptionsCustomerBalanceBankTransferEuBankTransfer? = nil, type: String? = nil) {
            self.euBankTransfer = euBankTransfer
            self.type = type
        }
    }
}
