public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxCalculation: Hashable, Sendable, JSON.Coded {
        public var amountTotal: Int64
        public var currency: String
        public var customerDetails: Stripe.TaxProductResourceCustomerDetails
        public var livemode: Bool
        public let object: Stripe.TaxCalculation.Object
        public var taxAmountExclusive: Int64
        public var taxAmountInclusive: Int64
        public var taxBreakdown: [Stripe.TaxProductResourceTaxBreakdown]
        public var taxDate: Int64
        public var customer: String?
        public var expiresAt: Int64?
        public var id: String?
        public var lineItems: Stripe.TaxCalculation.LineItems?
        public var shipFromDetails: Stripe.TaxProductResourceShipFromDetails?
        public var shippingCost: Stripe.TaxProductResourceTaxCalculationShippingCost?

        public init(
            amountTotal: Int64,
            currency: String,
            customerDetails: Stripe.TaxProductResourceCustomerDetails,
            livemode: Bool,
            taxAmountExclusive: Int64,
            taxAmountInclusive: Int64,
            taxBreakdown: [Stripe.TaxProductResourceTaxBreakdown],
            taxDate: Int64,
            customer: String? = nil,
            expiresAt: Int64? = nil,
            id: String? = nil,
            lineItems: Stripe.TaxCalculation.LineItems? = nil,
            shipFromDetails: Stripe.TaxProductResourceShipFromDetails? = nil,
            shippingCost: Stripe.TaxProductResourceTaxCalculationShippingCost? = nil
        ) {
            self.amountTotal = amountTotal
            self.currency = currency
            self.customerDetails = customerDetails
            self.livemode = livemode
            self.taxAmountExclusive = taxAmountExclusive
            self.taxAmountInclusive = taxAmountInclusive
            self.taxBreakdown = taxBreakdown
            self.taxDate = taxDate
            self.customer = customer
            self.expiresAt = expiresAt
            self.id = id
            self.lineItems = lineItems
            self.shipFromDetails = shipFromDetails
            self.shippingCost = shippingCost
            self.object = .taxCalculation
        }

        private init(
            amountTotal: Int64,
            currency: String,
            customerDetails: Stripe.TaxProductResourceCustomerDetails,
            livemode: Bool,
            object: Stripe.TaxCalculation.Object,
            taxAmountExclusive: Int64,
            taxAmountInclusive: Int64,
            taxBreakdown: [Stripe.TaxProductResourceTaxBreakdown],
            taxDate: Int64,
            customer: String?,
            expiresAt: Int64?,
            id: String?,
            lineItems: Stripe.TaxCalculation.LineItems?,
            shipFromDetails: Stripe.TaxProductResourceShipFromDetails?,
            shippingCost: Stripe.TaxProductResourceTaxCalculationShippingCost?
        ) {
            self.amountTotal = amountTotal
            self.currency = currency
            self.customerDetails = customerDetails
            self.livemode = livemode
            self.object = object
            self.taxAmountExclusive = taxAmountExclusive
            self.taxAmountInclusive = taxAmountInclusive
            self.taxBreakdown = taxBreakdown
            self.taxDate = taxDate
            self.customer = customer
            self.expiresAt = expiresAt
            self.id = id
            self.lineItems = lineItems
            self.shipFromDetails = shipFromDetails
            self.shippingCost = shippingCost
        }
    }
}

extension Stripe.TaxCalculation.LineItems.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxCalculation.LineItems {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.TaxCalculation.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxCalculation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TaxCalculationLineItem]
        public var hasMore: Bool
        public let object: Stripe.TaxCalculation.LineItems.Object
        public var url: String

        public init(data: [Stripe.TaxCalculationLineItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TaxCalculationLineItem], hasMore: Bool, object: Stripe.TaxCalculation.LineItems.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.TaxCalculation {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxCalculation = "tax.calculation"
    }
}
