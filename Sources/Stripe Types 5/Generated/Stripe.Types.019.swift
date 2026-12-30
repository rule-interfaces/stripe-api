public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxCalculationLineItem: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var amountTax: Int64
        public var id: String
        public var livemode: Bool
        public let object: Stripe.TaxCalculationLineItem.Object
        public var quantity: Int64
        public var taxBehavior: Stripe.TaxCalculationLineItem.TaxBehavior
        public var taxCode: String
        public var metadata: [String: String]?
        public var performanceLocation: String?
        public var product: String?
        public var reference: String?
        public var taxBreakdown: [Stripe.TaxProductResourceLineItemTaxBreakdown]?

        public init(
            amount: Int64,
            amountTax: Int64,
            id: String,
            livemode: Bool,
            quantity: Int64,
            taxBehavior: Stripe.TaxCalculationLineItem.TaxBehavior,
            taxCode: String,
            metadata: [String: String]? = nil,
            performanceLocation: String? = nil,
            product: String? = nil,
            reference: String? = nil,
            taxBreakdown: [Stripe.TaxProductResourceLineItemTaxBreakdown]? = nil
        ) {
            self.amount = amount
            self.amountTax = amountTax
            self.id = id
            self.livemode = livemode
            self.quantity = quantity
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.metadata = metadata
            self.performanceLocation = performanceLocation
            self.product = product
            self.reference = reference
            self.taxBreakdown = taxBreakdown
            self.object = .taxCalculationLineItem
        }

        private init(
            amount: Int64,
            amountTax: Int64,
            id: String,
            livemode: Bool,
            object: Stripe.TaxCalculationLineItem.Object,
            quantity: Int64,
            taxBehavior: Stripe.TaxCalculationLineItem.TaxBehavior,
            taxCode: String,
            metadata: [String: String]?,
            performanceLocation: String?,
            product: String?,
            reference: String?,
            taxBreakdown: [Stripe.TaxProductResourceLineItemTaxBreakdown]?
        ) {
            self.amount = amount
            self.amountTax = amountTax
            self.id = id
            self.livemode = livemode
            self.object = object
            self.quantity = quantity
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.metadata = metadata
            self.performanceLocation = performanceLocation
            self.product = product
            self.reference = reference
            self.taxBreakdown = taxBreakdown
        }
    }
}

extension Stripe.TaxCalculationLineItem.Object {
    public var description: String { rawValue }
}

extension Stripe.TaxCalculationLineItem.TaxBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclusive": .exclusive
            case "inclusive": .inclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclusive: "exclusive"
        case .inclusive: "inclusive"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxCalculationLineItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taxCalculationLineItem = "tax.calculation_line_item"
    }
}

extension Stripe.TaxCalculationLineItem {
    public enum TaxBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case other(String)
    }
}
