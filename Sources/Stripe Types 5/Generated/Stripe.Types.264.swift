public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryTotal: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var cashAdvances: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var discounts: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryDiscount?
        public var extraCharges: [Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryExtraCharge]?
        public var prepaidAmount: Int64?
        public var tax: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryTax?

        public init(
            amount: Int64? = nil,
            cashAdvances: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            discounts: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryDiscount? = nil,
            extraCharges: [Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryExtraCharge]? = nil,
            prepaidAmount: Int64? = nil,
            tax: Stripe.PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryTax? = nil
        ) {
            self.amount = amount
            self.cashAdvances = cashAdvances
            self.currency = currency
            self.discounts = discounts
            self.extraCharges = extraCharges
            self.prepaidAmount = prepaidAmount
            self.tax = tax
        }
    }
}
