public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesResourceInvoiceRendering: Hashable, Sendable, JSON.Coded {
        public var amountTaxDisplay: String?
        public var pdf: Stripe.InvoiceRenderingPdf?
        public var template: String?
        public var templateVersion: Int64?

        public init(amountTaxDisplay: String? = nil, pdf: Stripe.InvoiceRenderingPdf? = nil, template: String? = nil, templateVersion: Int64? = nil) {
            self.amountTaxDisplay = amountTaxDisplay
            self.pdf = pdf
            self.template = template
            self.templateVersion = templateVersion
        }
    }
}
