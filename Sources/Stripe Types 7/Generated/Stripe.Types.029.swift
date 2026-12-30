public import Coder
public import Decimal
public import ISO_4217
public import JSON
import JSON_Decimal
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItem: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var discountable: Bool
        public var discounts: [Stripe.Expandable<Stripe.Discount>]
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.LineItem.Object
        public var period: Stripe.InvoiceLineItemPeriod
        public var description: String?
        public var discountAmounts: [Stripe.DiscountsResourceDiscountAmount]?
        public var invoice: String?
        public var parent: Stripe.BillingBillResourceInvoicingLinesParentsInvoiceLineItemParent?
        public var pretaxCreditAmounts: [Stripe.InvoicesResourcePretaxCreditAmount]?
        public var pricing: Stripe.BillingBillResourceInvoicingPricingPricing?
        public var quantity: Int64?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        public var subtotal: Int64?
        public var taxes: [Stripe.BillingBillResourceInvoicingTaxesTax]?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            discountable: Bool,
            discounts: [Stripe.Expandable<Stripe.Discount>],
            id: String,
            livemode: Bool,
            metadata: [String: String],
            period: Stripe.InvoiceLineItemPeriod,
            description: String? = nil,
            discountAmounts: [Stripe.DiscountsResourceDiscountAmount]? = nil,
            invoice: String? = nil,
            parent: Stripe.BillingBillResourceInvoicingLinesParentsInvoiceLineItemParent? = nil,
            pretaxCreditAmounts: [Stripe.InvoicesResourcePretaxCreditAmount]? = nil,
            pricing: Stripe.BillingBillResourceInvoicingPricingPricing? = nil,
            quantity: Int64? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            subscription: Stripe.Expandable<Stripe.Subscription>? = nil,
            subtotal: Int64? = nil,
            taxes: [Stripe.BillingBillResourceInvoicingTaxesTax]? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.discountable = discountable
            self.discounts = discounts
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.period = period
            self.description = description
            self.discountAmounts = discountAmounts
            self.invoice = invoice
            self.parent = parent
            self.pretaxCreditAmounts = pretaxCreditAmounts
            self.pricing = pricing
            self.quantity = quantity
            self.quantityDecimal = quantityDecimal
            self.subscription = subscription
            self.subtotal = subtotal
            self.taxes = taxes
            self.object = .lineItem
        }

        private init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            discountable: Bool,
            discounts: [Stripe.Expandable<Stripe.Discount>],
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.LineItem.Object,
            period: Stripe.InvoiceLineItemPeriod,
            description: String?,
            discountAmounts: [Stripe.DiscountsResourceDiscountAmount]?,
            invoice: String?,
            parent: Stripe.BillingBillResourceInvoicingLinesParentsInvoiceLineItemParent?,
            pretaxCreditAmounts: [Stripe.InvoicesResourcePretaxCreditAmount]?,
            pricing: Stripe.BillingBillResourceInvoicingPricingPricing?,
            quantity: Int64?,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?,
            subscription: Stripe.Expandable<Stripe.Subscription>?,
            subtotal: Int64?,
            taxes: [Stripe.BillingBillResourceInvoicingTaxesTax]?
        ) {
            self.amount = amount
            self.currency = currency
            self.discountable = discountable
            self.discounts = discounts
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.period = period
            self.description = description
            self.discountAmounts = discountAmounts
            self.invoice = invoice
            self.parent = parent
            self.pretaxCreditAmounts = pretaxCreditAmounts
            self.pricing = pricing
            self.quantity = quantity
            self.quantityDecimal = quantityDecimal
            self.subscription = subscription
            self.subtotal = subtotal
            self.taxes = taxes
        }
    }
}

extension Stripe.LineItem.Object {
    public var description: String { rawValue }
}

extension Stripe.LineItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lineItem = "line_item"
    }
}
