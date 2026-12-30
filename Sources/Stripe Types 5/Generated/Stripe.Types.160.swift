public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingDisputeDuplicateEvidence: Hashable, Sendable, JSON.Coded {
        public var additionalDocumentation: Stripe.Expandable<Stripe.File>?
        public var cardStatement: Stripe.Expandable<Stripe.File>?
        public var cashReceipt: Stripe.Expandable<Stripe.File>?
        public var checkImage: Stripe.Expandable<Stripe.File>?
        public var explanation: String?
        public var originalTransaction: String?

        public init(
            additionalDocumentation: Stripe.Expandable<Stripe.File>? = nil,
            cardStatement: Stripe.Expandable<Stripe.File>? = nil,
            cashReceipt: Stripe.Expandable<Stripe.File>? = nil,
            checkImage: Stripe.Expandable<Stripe.File>? = nil,
            explanation: String? = nil,
            originalTransaction: String? = nil
        ) {
            self.additionalDocumentation = additionalDocumentation
            self.cardStatement = cardStatement
            self.cashReceipt = cashReceipt
            self.checkImage = checkImage
            self.explanation = explanation
            self.originalTransaction = originalTransaction
        }
    }
}
