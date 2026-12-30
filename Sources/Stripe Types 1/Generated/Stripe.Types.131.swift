public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSofortPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSunbitPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
