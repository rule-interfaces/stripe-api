public import JSON
public import Stripe_Types_1

extension Stripe {
    public enum ExternalAccount: Hashable, Sendable, JSON.Coded {
        indirect case bankAccount(Stripe.BankAccount)
        indirect case card(Stripe.Card)
        case other(JSON)
    }
}

extension Stripe.ExternalAccount {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("card") { return .card(try Stripe.Card.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("bank_account") { return .bankAccount(try Stripe.BankAccount.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bankAccount(let value): try Stripe.BankAccount.coder.json(value)
                case .card(let value): try Stripe.Card.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
