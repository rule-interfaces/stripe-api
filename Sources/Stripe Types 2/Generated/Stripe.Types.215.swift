public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsAlma: Hashable, Sendable, JSON.Coded {
        public var captureMethod: String?

        public init(captureMethod: String? = nil) {
            self.captureMethod = captureMethod
        }
    }
}
