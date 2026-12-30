public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedPayoutsFeatures: Hashable, Sendable, JSON.Coded {
        public var disableStripeUserAuthentication: Bool
        public var editPayoutSchedule: Bool
        public var externalAccountCollection: Bool
        public var instantPayouts: Bool
        public var standardPayouts: Bool

        public init(disableStripeUserAuthentication: Bool, editPayoutSchedule: Bool, externalAccountCollection: Bool, instantPayouts: Bool, standardPayouts: Bool) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
            self.editPayoutSchedule = editPayoutSchedule
            self.externalAccountCollection = externalAccountCollection
            self.instantPayouts = instantPayouts
            self.standardPayouts = standardPayouts
        }
    }
}
