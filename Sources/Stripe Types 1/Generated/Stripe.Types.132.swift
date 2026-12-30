public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSwishPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var reference: String?

        public init(reference: String? = nil) {
            self.reference = reference
        }
    }
}
