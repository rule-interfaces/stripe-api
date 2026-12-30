public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransfer: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransfer.TypeValue
        public var euBankTransfer: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceEuBankTransfer?
        public var gbBankTransfer: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceGbBankTransfer?
        public var jpBankTransfer: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceJpBankTransfer?
        public var reference: String?
        public var usBankTransfer: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceUsBankTransfer?

        public init(
            type: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransfer.TypeValue,
            euBankTransfer: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceEuBankTransfer? = nil,
            gbBankTransfer: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceGbBankTransfer? = nil,
            jpBankTransfer: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceJpBankTransfer? = nil,
            reference: String? = nil,
            usBankTransfer: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceUsBankTransfer? = nil
        ) {
            self.type = type
            self.euBankTransfer = euBankTransfer
            self.gbBankTransfer = gbBankTransfer
            self.jpBankTransfer = jpBankTransfer
            self.reference = reference
            self.usBankTransfer = usBankTransfer
        }
    }
}

extension Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransfer.TypeValue {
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

extension Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransfer {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euBankTransfer
        case gbBankTransfer
        case jpBankTransfer
        case mxBankTransfer
        case usBankTransfer
        case other(String)
    }
}
