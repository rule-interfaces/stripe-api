public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryInboundTransfersResourceFailureDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.TreasuryInboundTransfersResourceFailureDetails.Code
        public var networkDetails: Stripe.TreasuryInboundTransfersResourceFailureDetailsResourceNetworkDetails?

        public init(code: Stripe.TreasuryInboundTransfersResourceFailureDetails.Code, networkDetails: Stripe.TreasuryInboundTransfersResourceFailureDetailsResourceNetworkDetails? = nil) {
            self.code = code
            self.networkDetails = networkDetails
        }
    }
}

extension Stripe.TreasuryInboundTransfersResourceFailureDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_closed": .accountClosed
            case "account_frozen": .accountFrozen
            case "bank_account_restricted": .bankAccountRestricted
            case "bank_ownership_changed": .bankOwnershipChanged
            case "debit_not_authorized": .debitNotAuthorized
            case "incorrect_account_holder_address": .incorrectAccountHolderAddress
            case "incorrect_account_holder_name": .incorrectAccountHolderName
            case "incorrect_account_holder_tax_id": .incorrectAccountHolderTaxId
            case "insufficient_funds": .insufficientFunds
            case "invalid_account_number": .invalidAccountNumber
            case "invalid_currency": .invalidCurrency
            case "no_account": .noAccount
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountClosed: "account_closed"
        case .accountFrozen: "account_frozen"
        case .bankAccountRestricted: "bank_account_restricted"
        case .bankOwnershipChanged: "bank_ownership_changed"
        case .debitNotAuthorized: "debit_not_authorized"
        case .incorrectAccountHolderAddress: "incorrect_account_holder_address"
        case .incorrectAccountHolderName: "incorrect_account_holder_name"
        case .incorrectAccountHolderTaxId: "incorrect_account_holder_tax_id"
        case .insufficientFunds: "insufficient_funds"
        case .invalidAccountNumber: "invalid_account_number"
        case .invalidCurrency: "invalid_currency"
        case .noAccount: "no_account"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.TreasuryInboundTransfersResourceFailureDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountClosed
        case accountFrozen
        case bankAccountRestricted
        case bankOwnershipChanged
        case debitNotAuthorized
        case incorrectAccountHolderAddress
        case incorrectAccountHolderName
        case incorrectAccountHolderTaxId
        case insufficientFunds
        case invalidAccountNumber
        case invalidCurrency
        case noAccount
        case other
        case otherValue(String)
    }
}
