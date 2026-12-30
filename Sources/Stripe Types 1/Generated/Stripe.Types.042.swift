public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackOptionsStatusTransitions: Hashable, Sendable, JSON.Coded {
        public var deactivatedAt: Int64?

        public init(deactivatedAt: Int64? = nil) {
            self.deactivatedAt = deactivatedAt
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingMeterResourceBillingMeterEventAdjustmentCancel: Hashable, Sendable, JSON.Coded {
        public var identifier: String?

        public init(identifier: String? = nil) {
            self.identifier = identifier
        }
    }
}
