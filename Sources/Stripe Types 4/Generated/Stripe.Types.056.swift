public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountrySpecVerificationFields: Hashable, Sendable, JSON.Coded {
        public var company: Stripe.CountrySpecVerificationFieldDetails
        public var individual: Stripe.CountrySpecVerificationFieldDetails

        public init(company: Stripe.CountrySpecVerificationFieldDetails, individual: Stripe.CountrySpecVerificationFieldDetails) {
            self.company = company
            self.individual = individual
        }
    }
}
