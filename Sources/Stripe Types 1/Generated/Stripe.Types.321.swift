public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsCustomerBalanceBankTransferEuBankTransfer: Hashable, Sendable, JSON.Coded {
        public var country: Stripe.InvoicePaymentMethodOptionsCustomerBalanceBankTransferEuBankTransfer.Country

        public init(country: Stripe.InvoicePaymentMethodOptionsCustomerBalanceBankTransferEuBankTransfer.Country) {
            self.country = country
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsCustomerBalanceBankTransferEuBankTransfer.Country {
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

extension Stripe.InvoicePaymentMethodOptionsCustomerBalanceBankTransferEuBankTransfer {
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
