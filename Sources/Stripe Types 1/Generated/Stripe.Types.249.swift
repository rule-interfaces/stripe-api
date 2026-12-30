public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeEnhancedEvidenceMastercardCompliance: Hashable, Sendable, JSON.Coded {
        public var feeAcknowledged: Bool

        public init(feeAcknowledged: Bool) {
            self.feeAcknowledged = feeAcknowledged
        }
    }
}
