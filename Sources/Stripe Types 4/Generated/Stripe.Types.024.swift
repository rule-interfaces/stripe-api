public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2CoreVaultUsBankAccount: Hashable, Sendable, JSON.Coded {
        public var archived: Bool
        public var bankAccountType: Stripe.V2CoreVaultUsBankAccount.BankAccountType
        public var bankName: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var last4: String
        public var livemode: Bool
        public let object: Stripe.V2CoreVaultUsBankAccount.Object
        public var restricted: Bool
        public var supportedCurrencies: [String]
        public var verification: Stripe.V2CoreVaultUsBankAccount.Verification
        public var fedwireRoutingNumber: String?
        public var financialConnectionsAccount: String?
        public var routingNumber: String?

        public init(
            archived: Bool,
            bankAccountType: Stripe.V2CoreVaultUsBankAccount.BankAccountType,
            bankName: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            last4: String,
            livemode: Bool,
            restricted: Bool,
            supportedCurrencies: [String],
            verification: Stripe.V2CoreVaultUsBankAccount.Verification,
            fedwireRoutingNumber: String? = nil,
            financialConnectionsAccount: String? = nil,
            routingNumber: String? = nil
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
            self.verification = verification
            self.fedwireRoutingNumber = fedwireRoutingNumber
            self.financialConnectionsAccount = financialConnectionsAccount
            self.routingNumber = routingNumber
            self.object = .v2CoreVaultUsBankAccount
        }

        private init(
            archived: Bool,
            bankAccountType: Stripe.V2CoreVaultUsBankAccount.BankAccountType,
            bankName: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            last4: String,
            livemode: Bool,
            object: Stripe.V2CoreVaultUsBankAccount.Object,
            restricted: Bool,
            supportedCurrencies: [String],
            verification: Stripe.V2CoreVaultUsBankAccount.Verification,
            fedwireRoutingNumber: String?,
            financialConnectionsAccount: String?,
            routingNumber: String?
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
            self.verification = verification
            self.fedwireRoutingNumber = fedwireRoutingNumber
            self.financialConnectionsAccount = financialConnectionsAccount
            self.routingNumber = routingNumber
        }
    }
}

extension Stripe.V2CoreVaultUsBankAccount.BankAccountType {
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

extension Stripe.V2CoreVaultUsBankAccount.Object {
    public var description: String { rawValue }
}

extension Stripe.V2CoreVaultUsBankAccount.Verification.MicrodepositVerificationDetails.MicrodepositType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amounts": .amounts
            case "descriptor_code": .descriptorCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amounts: "amounts"
        case .descriptorCode: "descriptor_code"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreVaultUsBankAccount.Verification.MicrodepositVerificationDetails {
    public enum MicrodepositType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amounts
        case descriptorCode
        case other(String)
    }
}

extension Stripe.V2CoreVaultUsBankAccount.Verification.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "awaiting_verification": .awaitingVerification
            case "unverified": .unverified
            case "verification_failed": .verificationFailed
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaitingVerification: "awaiting_verification"
        case .unverified: "unverified"
        case .verificationFailed: "verification_failed"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Stripe.V2CoreVaultUsBankAccount.Verification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrodepositVerificationDetails: Hashable, Sendable, JSON.Coded {
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var microdepositType: Stripe.V2CoreVaultUsBankAccount.Verification.MicrodepositVerificationDetails.MicrodepositType
        public var sent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            microdepositType: Stripe.V2CoreVaultUsBankAccount.Verification.MicrodepositVerificationDetails.MicrodepositType,
            sent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.expires = expires
            self.microdepositType = microdepositType
            self.sent = sent
        }
    }
}

extension Stripe.V2CoreVaultUsBankAccount.Verification {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaitingVerification
        case unverified
        case verificationFailed
        case verified
        case other(String)
    }
}

extension Stripe.V2CoreVaultUsBankAccount {
    public enum BankAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension Stripe.V2CoreVaultUsBankAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2CoreVaultUsBankAccount = "v2.core.vault.us_bank_account"
    }
}

extension Stripe.V2CoreVaultUsBankAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verification: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2CoreVaultUsBankAccount.Verification.Status
        public var microdepositVerificationDetails: Stripe.V2CoreVaultUsBankAccount.Verification.MicrodepositVerificationDetails?

        public init(status: Stripe.V2CoreVaultUsBankAccount.Verification.Status, microdepositVerificationDetails: Stripe.V2CoreVaultUsBankAccount.Verification.MicrodepositVerificationDetails? = nil) {
            self.status = status
            self.microdepositVerificationDetails = microdepositVerificationDetails
        }
    }
}
