public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSessionResourceComponentsResourcePricingTable: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceSettingCustomerRenderingOptions: Hashable, Sendable, JSON.Coded {
        public var amountTaxDisplay: String?
        public var template: String?

        public init(amountTaxDisplay: String? = nil, template: String? = nil) {
            self.amountTaxDisplay = amountTaxDisplay
            self.template = template
        }
    }
}
