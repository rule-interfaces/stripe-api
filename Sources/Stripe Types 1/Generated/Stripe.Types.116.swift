public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutFpxPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutGiropayPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
