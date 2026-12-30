public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalEntityCompanyVerification: Hashable, Sendable, JSON.Coded {
        public var document: Stripe.LegalEntityCompanyVerificationDocument

        public init(document: Stripe.LegalEntityCompanyVerificationDocument) {
            self.document = document
        }
    }
}
