public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var amountDiscount: Int64
        public var amountSubtotal: Int64
        public var amountTax: Int64
        public var amountTotal: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public let object: Stripe.Item.Object
        public var adjustableQuantity: Stripe.LineItemsAdjustableQuantity?
        public var description: String?
        public var discounts: [Stripe.LineItemsDiscountAmount]?
        public var metadata: [String: String]?
        public var price: Stripe.Price?
        public var quantity: Int64?
        public var taxes: [Stripe.LineItemsTaxAmount]?

        public init(
            amountDiscount: Int64,
            amountSubtotal: Int64,
            amountTax: Int64,
            amountTotal: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            adjustableQuantity: Stripe.LineItemsAdjustableQuantity? = nil,
            description: String? = nil,
            discounts: [Stripe.LineItemsDiscountAmount]? = nil,
            metadata: [String: String]? = nil,
            price: Stripe.Price? = nil,
            quantity: Int64? = nil,
            taxes: [Stripe.LineItemsTaxAmount]? = nil
        ) {
            self.amountDiscount = amountDiscount
            self.amountSubtotal = amountSubtotal
            self.amountTax = amountTax
            self.amountTotal = amountTotal
            self.currency = currency
            self.id = id
            self.adjustableQuantity = adjustableQuantity
            self.description = description
            self.discounts = discounts
            self.metadata = metadata
            self.price = price
            self.quantity = quantity
            self.taxes = taxes
            self.object = .item
        }

        private init(
            amountDiscount: Int64,
            amountSubtotal: Int64,
            amountTax: Int64,
            amountTotal: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            object: Stripe.Item.Object,
            adjustableQuantity: Stripe.LineItemsAdjustableQuantity?,
            description: String?,
            discounts: [Stripe.LineItemsDiscountAmount]?,
            metadata: [String: String]?,
            price: Stripe.Price?,
            quantity: Int64?,
            taxes: [Stripe.LineItemsTaxAmount]?
        ) {
            self.amountDiscount = amountDiscount
            self.amountSubtotal = amountSubtotal
            self.amountTax = amountTax
            self.amountTotal = amountTotal
            self.currency = currency
            self.id = id
            self.object = object
            self.adjustableQuantity = adjustableQuantity
            self.description = description
            self.discounts = discounts
            self.metadata = metadata
            self.price = price
            self.quantity = quantity
            self.taxes = taxes
        }
    }
}

extension Stripe.Item.Object {
    public var description: String { rawValue }
}

extension Stripe.Item {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case item
    }
}
