public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordAfterpayClearpay: Hashable, Sendable, JSON.Coded {
        public var orderId: String?
        public var reference: String?

        public init(orderId: String? = nil, reference: String? = nil) {
            self.orderId = orderId
            self.reference = reference
        }
    }
}
