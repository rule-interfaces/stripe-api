public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsCustomerBalanceEuBankAccount: Hashable, Sendable, JSON.Coded {
        public var country: Stripe.PaymentMethodOptionsCustomerBalanceEuBankAccount.Country

        public init(country: Stripe.PaymentMethodOptionsCustomerBalanceEuBankAccount.Country) {
            self.country = country
        }
    }
}

extension Stripe.PaymentMethodOptionsCustomerBalanceEuBankAccount.Country {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BE": .be
            case "DE": .de
            case "ES": .es
            case "FR": .fr
            case "IE": .ie
            case "NL": .nl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .be: "BE"
        case .de: "DE"
        case .es: "ES"
        case .fr: "FR"
        case .ie: "IE"
        case .nl: "NL"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodOptionsCustomerBalanceEuBankAccount {
    public enum Country: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case be
        case de
        case es
        case fr
        case ie
        case nl
        case other(String)
    }
}
