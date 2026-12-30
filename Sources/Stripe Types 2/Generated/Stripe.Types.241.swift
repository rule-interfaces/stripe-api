public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentPaymentMethodOptionsSwish: Hashable, Sendable, JSON.Coded {
        public var reference: String?
        public var setupFutureUsage: String?

        public init(reference: String? = nil, setupFutureUsage: String? = nil) {
            self.reference = reference
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
