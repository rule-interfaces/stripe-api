public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourceProcessorDetailsResourceCustomDetails: Hashable, Sendable, JSON.Coded {
        public var paymentReference: String?

        public init(paymentReference: String? = nil) {
            self.paymentReference = paymentReference
        }
    }
}
