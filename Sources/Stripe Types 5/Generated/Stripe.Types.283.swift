public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTax: Hashable, Sendable, JSON.Coded {
        public var taxExemptIndicator: Bool?
        public var taxItems: [Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTaxItem]?

        public init(taxExemptIndicator: Bool? = nil, taxItems: [Stripe.PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTaxItem]? = nil) {
            self.taxExemptIndicator = taxExemptIndicator
            self.taxItems = taxItems
        }
    }
}
