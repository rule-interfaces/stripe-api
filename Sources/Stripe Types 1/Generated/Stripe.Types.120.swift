public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutKonbiniPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var expiresAfterDays: Int64?
        public var setupFutureUsage: String?

        public init(expiresAfterDays: Int64? = nil, setupFutureUsage: String? = nil) {
            self.expiresAfterDays = expiresAfterDays
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
