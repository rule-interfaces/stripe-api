public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GelatoVerificationReportOptions: Hashable, Sendable, JSON.Coded {
        public var document: Stripe.GelatoReportDocumentOptions?
        public var idNumber: JSON?

        public init(document: Stripe.GelatoReportDocumentOptions? = nil, idNumber: JSON? = nil) {
            self.document = document
            self.idNumber = idNumber
        }
    }
}
