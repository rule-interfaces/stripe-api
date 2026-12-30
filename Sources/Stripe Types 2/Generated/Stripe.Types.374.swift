public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalSubscriptionUpdateProductAdjustableQuantity: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var minimum: Int64
        public var maximum: Int64?

        public init(enabled: Bool, minimum: Int64, maximum: Int64? = nil) {
            self.enabled = enabled
            self.minimum = minimum
            self.maximum = maximum
        }
    }
}
