public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionScheduleAddInvoiceItem: Hashable, Sendable, JSON.Coded {
        public var discounts: [Stripe.DiscountsResourceStackableDiscountWithDiscountEnd]
        public var price: Stripe.SubscriptionScheduleAddInvoiceItem.Price
        public var discountable: Bool?
        public var metadata: [String: String]?
        public var period: Stripe.SubscriptionScheduleAddInvoiceItemPeriod?
        public var quantity: Int64?
        public var taxRates: [Stripe.TaxRate]?

        public init(
            discounts: [Stripe.DiscountsResourceStackableDiscountWithDiscountEnd],
            price: Stripe.SubscriptionScheduleAddInvoiceItem.Price,
            discountable: Bool? = nil,
            metadata: [String: String]? = nil,
            period: Stripe.SubscriptionScheduleAddInvoiceItemPeriod? = nil,
            quantity: Int64? = nil,
            taxRates: [Stripe.TaxRate]? = nil
        ) {
            self.discounts = discounts
            self.price = price
            self.discountable = discountable
            self.metadata = metadata
            self.period = period
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension Stripe.SubscriptionScheduleAddInvoiceItem.Price {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("price") { return .deletedPrice(try Stripe.DeletedPrice.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("price") { return .price(try Stripe.Price.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .price(let value): try Stripe.Price.coder.json(value)
                case .deletedPrice(let value): try Stripe.DeletedPrice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.SubscriptionScheduleAddInvoiceItem {
    public enum Price: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case price(Stripe.Price)
        indirect case deletedPrice(Stripe.DeletedPrice)
        case other(JSON)
    }
}
