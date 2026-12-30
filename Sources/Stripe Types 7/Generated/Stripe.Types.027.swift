public import Coder
public import Decimal
public import ISO_4217
public import JSON
import JSON_Decimal
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_5
public import Stripe_Types_6

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoiceitem: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var customer: Stripe.Invoiceitem.Customer
        public var date: Int64
        public var discountable: Bool
        public var id: String
        public var livemode: Bool
        public let object: Stripe.Invoiceitem.Object
        public var period: Stripe.InvoiceLineItemPeriod
        public var proration: Bool
        public var quantity: Int64
        public var customerAccount: String?
        public var description: String?
        public var discounts: [Stripe.Expandable<Stripe.Discount>]?
        public var frozenFields: [Stripe.Invoiceitem.FrozenFields]?
        public var invoice: Stripe.Expandable<Stripe.Invoice>?
        public var invoicingRules: [Stripe.InvoicingRule]?
        public var metadata: [String: String]?
        public var netAmount: Int64?
        public var parent: Stripe.BillingBillResourceInvoiceItemParentsInvoiceItemParent?
        public var pricing: Stripe.BillingBillResourceInvoicingPricingPricing?
        public var prorationDetails: Stripe.ProrationDetails?
        public var quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var taxRates: [Stripe.TaxRate]?
        public var testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?

        public init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            customer: Stripe.Invoiceitem.Customer,
            date: Int64,
            discountable: Bool,
            id: String,
            livemode: Bool,
            period: Stripe.InvoiceLineItemPeriod,
            proration: Bool,
            quantity: Int64,
            customerAccount: String? = nil,
            description: String? = nil,
            discounts: [Stripe.Expandable<Stripe.Discount>]? = nil,
            frozenFields: [Stripe.Invoiceitem.FrozenFields]? = nil,
            invoice: Stripe.Expandable<Stripe.Invoice>? = nil,
            invoicingRules: [Stripe.InvoicingRule]? = nil,
            metadata: [String: String]? = nil,
            netAmount: Int64? = nil,
            parent: Stripe.BillingBillResourceInvoiceItemParentsInvoiceItemParent? = nil,
            pricing: Stripe.BillingBillResourceInvoicingPricingPricing? = nil,
            prorationDetails: Stripe.ProrationDetails? = nil,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            taxRates: [Stripe.TaxRate]? = nil,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.customer = customer
            self.date = date
            self.discountable = discountable
            self.id = id
            self.livemode = livemode
            self.period = period
            self.proration = proration
            self.quantity = quantity
            self.customerAccount = customerAccount
            self.description = description
            self.discounts = discounts
            self.frozenFields = frozenFields
            self.invoice = invoice
            self.invoicingRules = invoicingRules
            self.metadata = metadata
            self.netAmount = netAmount
            self.parent = parent
            self.pricing = pricing
            self.prorationDetails = prorationDetails
            self.quantityDecimal = quantityDecimal
            self.taxRates = taxRates
            self.testClock = testClock
            self.object = .invoiceitem
        }

        private init(
            amount: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            customer: Stripe.Invoiceitem.Customer,
            date: Int64,
            discountable: Bool,
            id: String,
            livemode: Bool,
            object: Stripe.Invoiceitem.Object,
            period: Stripe.InvoiceLineItemPeriod,
            proration: Bool,
            quantity: Int64,
            customerAccount: String?,
            description: String?,
            discounts: [Stripe.Expandable<Stripe.Discount>]?,
            frozenFields: [Stripe.Invoiceitem.FrozenFields]?,
            invoice: Stripe.Expandable<Stripe.Invoice>?,
            invoicingRules: [Stripe.InvoicingRule]?,
            metadata: [String: String]?,
            netAmount: Int64?,
            parent: Stripe.BillingBillResourceInvoiceItemParentsInvoiceItemParent?,
            pricing: Stripe.BillingBillResourceInvoicingPricingPricing?,
            prorationDetails: Stripe.ProrationDetails?,
            quantityDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?,
            taxRates: [Stripe.TaxRate]?,
            testClock: Stripe.Expandable<Stripe.TestHelpersTestClock>?
        ) {
            self.amount = amount
            self.currency = currency
            self.customer = customer
            self.date = date
            self.discountable = discountable
            self.id = id
            self.livemode = livemode
            self.object = object
            self.period = period
            self.proration = proration
            self.quantity = quantity
            self.customerAccount = customerAccount
            self.description = description
            self.discounts = discounts
            self.frozenFields = frozenFields
            self.invoice = invoice
            self.invoicingRules = invoicingRules
            self.metadata = metadata
            self.netAmount = netAmount
            self.parent = parent
            self.pricing = pricing
            self.prorationDetails = prorationDetails
            self.quantityDecimal = quantityDecimal
            self.taxRates = taxRates
            self.testClock = testClock
        }
    }
}

extension Stripe.Invoiceitem.Customer {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("customer") { return .deletedCustomer(try Stripe.DeletedCustomer.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("customer") { return .customer(try Stripe.Customer.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .customer(let value): try Stripe.Customer.coder.json(value)
                case .deletedCustomer(let value): try Stripe.DeletedCustomer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Invoiceitem.FrozenFields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "discounts": .discounts
            case "pricing": .pricing
            case "quantity": .quantity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discounts: "discounts"
        case .pricing: "pricing"
        case .quantity: "quantity"
        case .other(let value): value
        }
    }
}

extension Stripe.Invoiceitem.Object {
    public var description: String { rawValue }
}

extension Stripe.Invoiceitem {
    public enum Customer: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case customer(Stripe.Customer)
        indirect case deletedCustomer(Stripe.DeletedCustomer)
        case other(JSON)
    }
}

extension Stripe.Invoiceitem {
    public enum FrozenFields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discounts
        case pricing
        case quantity
        case other(String)
    }
}

extension Stripe.Invoiceitem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invoiceitem
    }
}
