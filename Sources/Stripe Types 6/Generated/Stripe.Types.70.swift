public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionDisplayBankTransferInstructions: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.PaymentIntentNextActionDisplayBankTransferInstructions.TypeValue
        public var amountRemaining: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var financialAddresses: [Stripe.FundingInstructionsBankTransferFinancialAddress]?
        public var hostedInstructionsUrl: String?
        public var reference: String?

        public init(
            type: Stripe.PaymentIntentNextActionDisplayBankTransferInstructions.TypeValue,
            amountRemaining: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            financialAddresses: [Stripe.FundingInstructionsBankTransferFinancialAddress]? = nil,
            hostedInstructionsUrl: String? = nil,
            reference: String? = nil
        ) {
            self.type = type
            self.amountRemaining = amountRemaining
            self.currency = currency
            self.financialAddresses = financialAddresses
            self.hostedInstructionsUrl = hostedInstructionsUrl
            self.reference = reference
        }
    }
}

extension Stripe.PaymentIntentNextActionDisplayBankTransferInstructions.TypeValue {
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

extension Stripe.PaymentIntentNextActionDisplayBankTransferInstructions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euBankTransfer
        case gbBankTransfer
        case jpBankTransfer
        case mxBankTransfer
        case usBankTransfer
        case other(String)
    }
}
