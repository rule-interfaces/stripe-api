public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardholderCardIssuing: Hashable, Sendable, JSON.Coded {
        public var userTermsAcceptance: Stripe.IssuingCardholderUserTermsAcceptance?

        public init(userTermsAcceptance: Stripe.IssuingCardholderUserTermsAcceptance? = nil) {
            self.userTermsAcceptance = userTermsAcceptance
        }
    }
}
