public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutBilliePaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}
