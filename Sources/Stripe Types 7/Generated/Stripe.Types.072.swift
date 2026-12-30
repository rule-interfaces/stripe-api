public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceCollectionDetails: Hashable, Sendable, JSON.Coded {
        public var requiresAttention: Stripe.SubscriptionsResourceRequiresAttention?

        public init(requiresAttention: Stripe.SubscriptionsResourceRequiresAttention? = nil) {
            self.requiresAttention = requiresAttention
        }
    }
}
