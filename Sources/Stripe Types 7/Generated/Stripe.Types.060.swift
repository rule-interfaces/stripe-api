public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscountsResourceDiscountAmount: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var discount: Stripe.DiscountsResourceDiscountAmount.Discount

        public init(amount: Int64, discount: Stripe.DiscountsResourceDiscountAmount.Discount) {
            self.amount = amount
            self.discount = discount
        }
    }
}

extension Stripe.DiscountsResourceDiscountAmount.Discount {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("discount") { return .deletedDiscount(try Stripe.DeletedDiscount.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("discount") { return .discount(try Stripe.Discount.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .discount(let value): try Stripe.Discount.coder.json(value)
                case .deletedDiscount(let value): try Stripe.DeletedDiscount.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.DiscountsResourceDiscountAmount {
    public enum Discount: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case discount(Stripe.Discount)
        indirect case deletedDiscount(Stripe.DeletedDiscount)
        case other(JSON)
    }
}
