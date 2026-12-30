public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceStatusDetailsPublic: Hashable, Sendable, JSON.Coded {
        public var paused: Stripe.SubscriptionsResourcePausedStatusDetailsPublic

        public init(paused: Stripe.SubscriptionsResourcePausedStatusDetailsPublic) {
            self.paused = paused
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceTrialSettingsTrialSettings: Hashable, Sendable, JSON.Coded {
        public var endBehavior: Stripe.SubscriptionsResourceTrialSettingsEndBehavior

        public init(endBehavior: Stripe.SubscriptionsResourceTrialSettingsEndBehavior) {
            self.endBehavior = endBehavior
        }
    }
}
