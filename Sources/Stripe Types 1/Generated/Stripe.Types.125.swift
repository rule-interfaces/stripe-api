public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutOxxoPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var expiresAfterDays: Int64
        public var setupFutureUsage: String?

        public init(expiresAfterDays: Int64, setupFutureUsage: String? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutP24PaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
