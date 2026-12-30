public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionItemBillingThresholds: Hashable, Sendable, JSON.Coded {
        public var usageGte: Int64?

        public init(usageGte: Int64? = nil) {
            self.usageGte = usageGte
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsTrialsResourceCurrentTrial: Hashable, Sendable, JSON.Coded {
        public var endDate: Int64
        public var startDate: Int64
        public var trialOffer: String

        public init(endDate: Int64, startDate: Int64, trialOffer: String) {
            self.endDate = endDate
            self.startDate = startDate
            self.trialOffer = trialOffer
        }
    }
}
