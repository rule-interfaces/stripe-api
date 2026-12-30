public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardholderVerification: Hashable, Sendable, JSON.Coded {
        public var document: Stripe.IssuingCardholderIdDocument?

        public init(document: Stripe.IssuingCardholderIdDocument? = nil) {
            self.document = document
        }
    }
}
