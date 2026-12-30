public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryOutboundTransfersResourceReturnedDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.TreasuryOutboundTransfersResourceReturnedDetails.Code
        public var transaction: Stripe.Expandable<Stripe.TreasuryTransaction>
        public var networkDetails: Stripe.TreasurySharedResourceFailureDetailsNetworkDetails?

        public init(
            code: Stripe.TreasuryOutboundTransfersResourceReturnedDetails.Code,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>,
            networkDetails: Stripe.TreasurySharedResourceFailureDetailsNetworkDetails? = nil
        ) {
            self.code = code
            self.transaction = transaction
            self.networkDetails = networkDetails
        }
    }
}

extension Stripe.TreasuryOutboundTransfersResourceReturnedDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_closed": .accountClosed
            case "account_frozen": .accountFrozen
            case "bank_account_restricted": .bankAccountRestricted
            case "bank_ownership_changed": .bankOwnershipChanged
            case "declined": .declined
            case "incorrect_account_holder_name": .incorrectAccountHolderName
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
        case .declined: "declined"
        case .incorrectAccountHolderName: "incorrect_account_holder_name"
        case .invalidAccountNumber: "invalid_account_number"
        case .invalidCurrency: "invalid_currency"
        case .noAccount: "no_account"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.TreasuryOutboundTransfersResourceReturnedDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountClosed
        case accountFrozen
        case bankAccountRestricted
        case bankOwnershipChanged
        case declined
        case incorrectAccountHolderName
        case invalidAccountNumber
        case invalidCurrency
        case noAccount
        case other
        case otherValue(String)
    }
}
