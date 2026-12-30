public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalFlowsFlowSubscriptionUpdate: Hashable, Sendable, JSON.Coded {
        public var subscription: String

        public init(subscription: String) {
            self.subscription = subscription
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarRule: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var id: String
        public var predicate: String

        public init(action: String, id: String, predicate: String) {
            self.action = action
            self.id = id
            self.predicate = predicate
        }
    }
}
