public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceSubscriptionPresentmentDetails: Hashable, Sendable, JSON.Coded {
        public var presentmentCurrency: String

        public init(presentmentCurrency: String) {
            self.presentmentCurrency = presentmentCurrency
        }
    }
}
