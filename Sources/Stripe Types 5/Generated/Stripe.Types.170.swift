public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordAlma: Hashable, Sendable, JSON.Coded {
        public var installments: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodAlmaDetailsResourceInstallments?
        public var transactionId: String?

        public init(installments: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodAlmaDetailsResourceInstallments? = nil, transactionId: String? = nil) {
            self.installments = installments
            self.transactionId = transactionId
        }
    }
}
