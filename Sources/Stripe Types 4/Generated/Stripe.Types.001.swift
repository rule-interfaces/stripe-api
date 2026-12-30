public import JSON
public import Stripe_Types_1

extension Stripe {
    public enum DeletedExternalAccount: Hashable, Sendable, JSON.Coded {
        indirect case deletedBankAccount(Stripe.DeletedBankAccount)
        indirect case deletedCard(Stripe.DeletedCard)
        case other(JSON)
    }
}

extension Stripe.DeletedExternalAccount {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("bank_account") { return .deletedBankAccount(try Stripe.DeletedBankAccount.coder.parse(json: json)) }
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("card") { return .deletedCard(try Stripe.DeletedCard.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deletedBankAccount(let value): try Stripe.DeletedBankAccount.coder.json(value)
                case .deletedCard(let value): try Stripe.DeletedCard.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
