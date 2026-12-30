public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingClocksResourceStatusDetailsAdvancingStatusDetails: Hashable, Sendable, JSON.Coded {
        public var targetFrozenTime: Int64

        public init(targetFrozenTime: Int64) {
            self.targetFrozenTime = targetFrozenTime
        }
    }
}
