public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordOxxo: Hashable, Sendable, JSON.Coded {
        public var number: String?

        public init(number: String? = nil) {
            self.number = number
        }
    }
}
