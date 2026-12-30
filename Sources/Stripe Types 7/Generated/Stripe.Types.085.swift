public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesResourcePretaxCreditAmount: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var type: Stripe.InvoicesResourcePretaxCreditAmount.TypeValue
        public var creditBalanceTransaction: Stripe.Expandable<Stripe.BillingCreditBalanceTransaction>?
        public var discount: Stripe.InvoicesResourcePretaxCreditAmount.Discount?

        public init(
            amount: Int64,
            type: Stripe.InvoicesResourcePretaxCreditAmount.TypeValue,
            creditBalanceTransaction: Stripe.Expandable<Stripe.BillingCreditBalanceTransaction>? = nil,
            discount: Stripe.InvoicesResourcePretaxCreditAmount.Discount? = nil
        ) {
            self.amount = amount
            self.type = type
            self.creditBalanceTransaction = creditBalanceTransaction
            self.discount = discount
        }
    }
}

extension Stripe.InvoicesResourcePretaxCreditAmount.Discount {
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

extension Stripe.InvoicesResourcePretaxCreditAmount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit_balance_transaction": .creditBalanceTransaction
            case "discount": .discount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditBalanceTransaction: "credit_balance_transaction"
        case .discount: "discount"
        case .other(let value): value
        }
    }
}

extension Stripe.InvoicesResourcePretaxCreditAmount {
    public enum Discount: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case discount(Stripe.Discount)
        indirect case deletedDiscount(Stripe.DeletedDiscount)
        case other(JSON)
    }
}

extension Stripe.InvoicesResourcePretaxCreditAmount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditBalanceTransaction
        case discount
        case other(String)
    }
}
