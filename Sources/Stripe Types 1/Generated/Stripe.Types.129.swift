public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSamsungPayPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSatispayPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}
