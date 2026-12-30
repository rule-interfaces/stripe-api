public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourceDefaultSettingsAutomaticTax: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var disabledReason: String?
        public var liability: Stripe.ConnectAccountReference?

        public init(enabled: Bool, disabledReason: String? = nil, liability: Stripe.ConnectAccountReference? = nil) {
            self.enabled = enabled
            self.disabledReason = disabledReason
            self.liability = liability
        }
    }
}
