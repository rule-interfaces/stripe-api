public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2CoreVaultGbBankAccount: Hashable, Sendable, JSON.Coded {
        public var archived: Bool
        public var bankAccountType: Stripe.V2CoreVaultGbBankAccount.BankAccountType
        public var bankName: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var last4: String
        public var livemode: Bool
        public let object: Stripe.V2CoreVaultGbBankAccount.Object
        public var restricted: Bool
        public var supportedCurrencies: [String]
        public var sortCode: String?

        public init(
            archived: Bool,
            bankAccountType: Stripe.V2CoreVaultGbBankAccount.BankAccountType,
            bankName: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            last4: String,
            livemode: Bool,
            restricted: Bool,
            supportedCurrencies: [String],
            sortCode: String? = nil
        ) {
            self.archived = archived
            self.bankAccountType = bankAccountType
            self.bankName = bankName
            self.created = created
            self.id = id
            self.last4 = last4
            self.livemode = livemode
            self.restricted = restricted
            self.supportedCurrencies = supportedCurrencies
            self.sortCode = sortCode
            self.object = .v2CoreVaultGbBankAccount
        }

        private init(
            archived: Bool,
            bankAccountType: Stripe.V2CoreVaultGbBankAccount.BankAccountType,
            bankName: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            last4: String,
            livemode: Bool,
            object: Stripe.V2CoreVaultGbBankAccount.Object,
            restricted: Bool,
            supportedCurrencies: [String],
            sortCode: String?
        ) {
            self.archived = archived
            self.bankAccountType = bankAccountType
            self.bankName = bankName
            self.created = created
            self.id = id
            self.last4 = last4
            self.livemode = livemode
            self.object = object
            self.restricted = restricted
            self.supportedCurrencies = supportedCurrencies
            self.sortCode = sortCode
        }
    }
}

extension Stripe.V2CoreVaultGbBankAccount.BankAccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checking": .checking
            case "savings": .savings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "checking"
        case .savings: "savings"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreVaultGbBankAccount.Object {
    public var description: String { rawValue }
}

extension Stripe.V2CoreVaultGbBankAccount {
    public enum BankAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension Stripe.V2CoreVaultGbBankAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2CoreVaultGbBankAccount = "v2.core.vault.gb_bank_account"
    }
}
