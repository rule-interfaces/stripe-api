public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundingInstructionsBankTransfer: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var financialAddresses: [Stripe.FundingInstructionsBankTransferFinancialAddress]
        public var type: Stripe.FundingInstructionsBankTransfer.TypeValue

        public init(country: String, financialAddresses: [Stripe.FundingInstructionsBankTransferFinancialAddress], type: Stripe.FundingInstructionsBankTransfer.TypeValue) {
            self.country = country
            self.financialAddresses = financialAddresses
            self.type = type
        }
    }
}

extension Stripe.FundingInstructionsBankTransfer.TypeValue {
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

extension Stripe.FundingInstructionsBankTransfer {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euBankTransfer
        case gbBankTransfer
        case jpBankTransfer
        case mxBankTransfer
        case usBankTransfer
        case other(String)
    }
}
