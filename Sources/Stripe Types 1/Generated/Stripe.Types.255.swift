public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceSettingCheckoutRenderingOptions: Hashable, Sendable, JSON.Coded {
        public var amountTaxDisplay: String?
        public var template: String?

        public init(amountTaxDisplay: String? = nil, template: String? = nil) {
            self.amountTaxDisplay = amountTaxDisplay
            self.template = template
        }
    }
}
