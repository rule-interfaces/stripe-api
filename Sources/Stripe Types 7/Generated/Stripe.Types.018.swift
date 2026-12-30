public import JSON
public import Stripe_Types_1
public import Stripe_Types_6

extension Stripe {
    public enum PaymentSource: Hashable, Sendable, JSON.Coded {
        indirect case account(Stripe.Account)
        indirect case bankAccount(Stripe.BankAccount)
        indirect case card(Stripe.Card)
        indirect case source(Stripe.Source)
        case other(JSON)
    }
}

extension Stripe.PaymentSource {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("source") { return .source(try Stripe.Source.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("card") { return .card(try Stripe.Card.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("bank_account") { return .bankAccount(try Stripe.BankAccount.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("account") { return .account(try Stripe.Account.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .account(let value): try Stripe.Account.coder.json(value)
                case .bankAccount(let value): try Stripe.BankAccount.coder.json(value)
                case .card(let value): try Stripe.Card.coder.json(value)
                case .source(let value): try Stripe.Source.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
