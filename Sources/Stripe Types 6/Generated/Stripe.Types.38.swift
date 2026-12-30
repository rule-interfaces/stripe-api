public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoicingPricingPricing: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.BillingBillResourceInvoicingPricingPricing.TypeValue
        public var priceDetails: Stripe.BillingBillResourceInvoicingPricingPricingPriceDetails?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(priceDetails: Stripe.BillingBillResourceInvoicingPricingPricingPriceDetails? = nil, unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil) {
            self.priceDetails = priceDetails
            self.unitAmountDecimal = unitAmountDecimal
            self.type = .priceDetails
        }

        private init(
            type: Stripe.BillingBillResourceInvoicingPricingPricing.TypeValue,
            priceDetails: Stripe.BillingBillResourceInvoicingPricingPricingPriceDetails?,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        ) {
            self.type = type
            self.priceDetails = priceDetails
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension Stripe.BillingBillResourceInvoicingPricingPricing.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.BillingBillResourceInvoicingPricingPricing {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case priceDetails = "price_details"
    }
}
