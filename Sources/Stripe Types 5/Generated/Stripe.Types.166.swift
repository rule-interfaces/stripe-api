public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingDisputeServiceNotAsDescribedEvidence: Hashable, Sendable, JSON.Coded {
        public var additionalDocumentation: Stripe.Expandable<Stripe.File>?
        public var canceledAt: Int64?
        public var cancellationReason: String?
        public var explanation: String?
        public var receivedAt: Int64?

        public init(additionalDocumentation: Stripe.Expandable<Stripe.File>? = nil, canceledAt: Int64? = nil, cancellationReason: String? = nil, explanation: String? = nil, receivedAt: Int64? = nil) {
            self.additionalDocumentation = additionalDocumentation
            self.canceledAt = canceledAt
            self.cancellationReason = cancellationReason
            self.explanation = explanation
            self.receivedAt = receivedAt
        }
    }
}
