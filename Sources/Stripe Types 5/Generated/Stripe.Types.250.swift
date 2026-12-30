public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsBillie: Hashable, Sendable, JSON.Coded {
        public var companyDetails: Stripe.InvoicePaymentMethodOptionsBillieCompanyDetails?
        public var reference: String?

        public init(companyDetails: Stripe.InvoicePaymentMethodOptionsBillieCompanyDetails? = nil, reference: String? = nil) {
            self.companyDetails = companyDetails
            self.reference = reference
        }
    }
}
