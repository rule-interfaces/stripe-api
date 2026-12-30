public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCustomDetails: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var type: String?

        public init(displayName: String, type: String? = nil) {
            self.displayName = displayName
            self.type = type
        }
    }
}
