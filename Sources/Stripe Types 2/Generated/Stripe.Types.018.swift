public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodConfigBizPaymentMethodConfigurationDetails: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var parent: String?

        public init(id: String, parent: String? = nil) {
            self.id = id
            self.parent = parent
        }
    }
}
