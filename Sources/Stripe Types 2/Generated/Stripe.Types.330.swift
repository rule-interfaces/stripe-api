public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentPaymentMethodOptionsMandateOptionsBlik: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Int64?
        public var type: String?

        public init(expiresAt: Int64? = nil, type: String? = nil) {
            self.expiresAt = expiresAt
            self.type = type
        }
    }
}
