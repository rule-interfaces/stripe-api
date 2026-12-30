public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationShipping: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.InsightsResourcesPaymentEvaluationAddress
        public var name: String?
        public var phone: String?

        public init(address: Stripe.InsightsResourcesPaymentEvaluationAddress, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}
