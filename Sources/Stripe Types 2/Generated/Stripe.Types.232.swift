public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsOxxo: Hashable, Sendable, JSON.Coded {
        public var expiresAfterDays: Int64
        public var setupFutureUsage: String?

        public init(expiresAfterDays: Int64, setupFutureUsage: String? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
