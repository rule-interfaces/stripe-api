public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingDisputeNoValidAuthorizationEvidence: Hashable, Sendable, JSON.Coded {
        public var additionalDocumentation: Stripe.Expandable<Stripe.File>?
        public var explanation: String?

        public init(additionalDocumentation: Stripe.Expandable<Stripe.File>? = nil, explanation: String? = nil) {
            self.additionalDocumentation = additionalDocumentation
            self.explanation = explanation
        }
    }
}
