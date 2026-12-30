public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsAlma: Hashable, Sendable, JSON.Coded {
        public var installments: Stripe.PaymentFlowsPrivatePaymentMethodsAlmaDetailsResourceInstallments?
        public var transactionId: String?

        public init(installments: Stripe.PaymentFlowsPrivatePaymentMethodsAlmaDetailsResourceInstallments? = nil, transactionId: String? = nil) {
            self.installments = installments
            self.transactionId = transactionId
        }
    }
}
