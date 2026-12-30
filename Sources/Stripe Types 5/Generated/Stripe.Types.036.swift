public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalEntityPersonVerification: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var additionalDocument: Stripe.LegalEntityPersonVerificationDocument?
        public var details: String?
        public var detailsCode: String?
        public var document: Stripe.LegalEntityPersonVerificationDocument?

        public init(
            status: String,
            additionalDocument: Stripe.LegalEntityPersonVerificationDocument? = nil,
            details: String? = nil,
            detailsCode: String? = nil,
            document: Stripe.LegalEntityPersonVerificationDocument? = nil
        ) {
            self.status = status
            self.additionalDocument = additionalDocument
            self.details = details
            self.detailsCode = detailsCode
            self.document = document
        }
    }
}
