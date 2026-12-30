public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutAfterpayClearpayPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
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
    public struct CheckoutAlipayPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
