public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutAuBecsDebitPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var setupFutureUsage: String?
        public var targetDate: String?

        public init(setupFutureUsage: String? = nil, targetDate: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
        }
    }
}
