public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordRevolutPay: Hashable, Sendable, JSON.Coded {
        public var funding: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodRevolutPayDetailsResourceFunding?
        public var transactionId: String?

        public init(funding: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodRevolutPayDetailsResourceFunding? = nil, transactionId: String? = nil) {
            self.funding = funding
            self.transactionId = transactionId
        }
    }
}
