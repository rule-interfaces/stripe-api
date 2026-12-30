public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoVerificationSessionOptions: Hashable, Sendable, JSON.Coded {
        public var document: Stripe.GelatoSessionDocumentOptions?
        public var email: Stripe.GelatoSessionEmailOptions?
        public var idNumber: JSON?
        public var matching: Stripe.GelatoSessionMatchingOptions?
        public var phone: Stripe.GelatoSessionPhoneOptions?

        public init(
            document: Stripe.GelatoSessionDocumentOptions? = nil,
            email: Stripe.GelatoSessionEmailOptions? = nil,
            idNumber: JSON? = nil,
            matching: Stripe.GelatoSessionMatchingOptions? = nil,
            phone: Stripe.GelatoSessionPhoneOptions? = nil
        ) {
            self.document = document
            self.email = email
            self.idNumber = idNumber
            self.matching = matching
            self.phone = phone
        }
    }
}
