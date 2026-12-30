public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsPromptpay: Hashable, Sendable, JSON.Coded {
        public var setupFutureUsage: String?

        public init(setupFutureUsage: String? = nil) {
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
