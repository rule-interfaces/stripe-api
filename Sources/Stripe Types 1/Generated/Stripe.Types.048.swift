public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemsAdjustableQuantity: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var maximum: Int64?
        public var minimum: Int64?

        public init(enabled: Bool, maximum: Int64? = nil, minimum: Int64? = nil) {
            self.enabled = enabled
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClimateRemovalsBeneficiary: Hashable, Sendable, JSON.Coded {
        public var publicName: String

        public init(publicName: String) {
            self.publicName = publicName
        }
    }
}
