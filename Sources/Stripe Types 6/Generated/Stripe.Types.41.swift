public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardholderIndividual: Hashable, Sendable, JSON.Coded {
        public var cardIssuing: Stripe.IssuingCardholderCardIssuing?
        public var dob: Stripe.IssuingCardholderIndividualDob?
        public var firstName: String?
        public var lastName: String?
        public var verification: Stripe.IssuingCardholderVerification?

        public init(
            cardIssuing: Stripe.IssuingCardholderCardIssuing? = nil,
            dob: Stripe.IssuingCardholderIndividualDob? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            verification: Stripe.IssuingCardholderVerification? = nil
        ) {
            self.cardIssuing = cardIssuing
            self.dob = dob
            self.firstName = firstName
            self.lastName = lastName
            self.verification = verification
        }
    }
}
