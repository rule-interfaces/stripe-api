public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutScalapayPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSequraPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}
