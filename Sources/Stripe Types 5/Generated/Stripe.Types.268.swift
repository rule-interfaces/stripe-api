public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsCustomerBalanceBankTransfer: Hashable, Sendable, JSON.Coded {
        public var euBankTransfer: Stripe.PaymentMethodOptionsCustomerBalanceEuBankAccount?
        public var requestedAddressTypes: [Stripe.PaymentMethodOptionsCustomerBalanceBankTransfer.RequestedAddressTypes]?
        public var type: Stripe.PaymentMethodOptionsCustomerBalanceBankTransfer.TypeValue?

        public init(
            euBankTransfer: Stripe.PaymentMethodOptionsCustomerBalanceEuBankAccount? = nil,
            requestedAddressTypes: [Stripe.PaymentMethodOptionsCustomerBalanceBankTransfer.RequestedAddressTypes]? = nil,
            type: Stripe.PaymentMethodOptionsCustomerBalanceBankTransfer.TypeValue? = nil
        ) {
            self.euBankTransfer = euBankTransfer
            self.requestedAddressTypes = requestedAddressTypes
            self.type = type
        }
    }
}

extension Stripe.PaymentMethodOptionsCustomerBalanceBankTransfer.RequestedAddressTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aba": .aba
            case "iban": .iban
            case "sepa": .sepa
            case "sort_code": .sortCode
            case "spei": .spei
            case "swift": .swift
            case "zengin": .zengin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aba: "aba"
        case .iban: "iban"
        case .sepa: "sepa"
        case .sortCode: "sort_code"
        case .spei: "spei"
        case .swift: "swift"
        case .zengin: "zengin"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodOptionsCustomerBalanceBankTransfer.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu_bank_transfer": .euBankTransfer
            case "gb_bank_transfer": .gbBankTransfer
            case "jp_bank_transfer": .jpBankTransfer
            case "mx_bank_transfer": .mxBankTransfer
            case "us_bank_transfer": .usBankTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .euBankTransfer: "eu_bank_transfer"
        case .gbBankTransfer: "gb_bank_transfer"
        case .jpBankTransfer: "jp_bank_transfer"
        case .mxBankTransfer: "mx_bank_transfer"
        case .usBankTransfer: "us_bank_transfer"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodOptionsCustomerBalanceBankTransfer {
    public enum RequestedAddressTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aba
        case iban
        case sepa
        case sortCode
        case spei
        case swift
        case zengin
        case other(String)
    }
}

extension Stripe.PaymentMethodOptionsCustomerBalanceBankTransfer {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euBankTransfer
        case gbBankTransfer
        case jpBankTransfer
        case mxBankTransfer
        case usBankTransfer
        case other(String)
    }
}
