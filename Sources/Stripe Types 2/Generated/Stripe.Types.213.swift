public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsAfterpayClearpay: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?
        public var reference: String?
        public var setupFutureUsage: String?

        public init(captureMethod: String? = nil, reference: String? = nil, setupFutureUsage: String? = nil) {
            self.captureMethod = captureMethod
            self.reference = reference
            self.setupFutureUsage = setupFutureUsage
        }
    }
}
