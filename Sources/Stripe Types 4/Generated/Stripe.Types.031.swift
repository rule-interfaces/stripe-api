public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementPayoutMethod: Hashable, Sendable, JSON.Coded {
        public var archived: Bool
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementPayoutMethod.Object
        public var restricted: Bool
        public var type: Stripe.V2MoneyManagementPayoutMethod.TypeValue
        public var usageStatus: Stripe.V2MoneyManagementPayoutMethod.UsageStatus
        public var bankAccount: Stripe.V2MoneyManagementPayoutMethod.BankAccount?
        public var card: Stripe.V2MoneyManagementPayoutMethod.Card?
        public var latestOutboundSetupIntent: String?

        public init(
            archived: Bool,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            restricted: Bool,
            type: Stripe.V2MoneyManagementPayoutMethod.TypeValue,
            usageStatus: Stripe.V2MoneyManagementPayoutMethod.UsageStatus,
            bankAccount: Stripe.V2MoneyManagementPayoutMethod.BankAccount? = nil,
            card: Stripe.V2MoneyManagementPayoutMethod.Card? = nil,
            latestOutboundSetupIntent: String? = nil
        ) {
            self.archived = archived
            self.created = created
            self.id = id
            self.livemode = livemode
            self.restricted = restricted
            self.type = type
            self.usageStatus = usageStatus
            self.bankAccount = bankAccount
            self.card = card
            self.latestOutboundSetupIntent = latestOutboundSetupIntent
            self.object = .v2MoneyManagementPayoutMethod
        }

        private init(
            archived: Bool,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2MoneyManagementPayoutMethod.Object,
            restricted: Bool,
            type: Stripe.V2MoneyManagementPayoutMethod.TypeValue,
            usageStatus: Stripe.V2MoneyManagementPayoutMethod.UsageStatus,
            bankAccount: Stripe.V2MoneyManagementPayoutMethod.BankAccount?,
            card: Stripe.V2MoneyManagementPayoutMethod.Card?,
            latestOutboundSetupIntent: String?
        ) {
            self.archived = archived
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.restricted = restricted
            self.type = type
            self.usageStatus = usageStatus
            self.bankAccount = bankAccount
            self.card = card
            self.latestOutboundSetupIntent = latestOutboundSetupIntent
        }
    }
}

extension Stripe.V2MoneyManagementPayoutMethod.BankAccount.BankAccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checking": .checking
            case "futsu": .futsu
            case "savings": .savings
            case "toza": .toza
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "checking"
        case .futsu: "futsu"
        case .savings: "savings"
        case .toza: "toza"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutMethod.BankAccount {
    public enum BankAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case futsu
        case savings
        case toza
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutMethod.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementPayoutMethod.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank_account": .bankAccount
            case "card": .card
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "bank_account"
        case .card: "card"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutMethod.UsageStatus.Payments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "eligible": .eligible
            case "ineligible": .ineligible
            case "invalid": .invalid
            case "requires_action": .requiresAction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .eligible: "eligible"
        case .ineligible: "ineligible"
        case .invalid: "invalid"
        case .requiresAction: "requires_action"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutMethod.UsageStatus.Transfers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "eligible": .eligible
            case "ineligible": .ineligible
            case "invalid": .invalid
            case "requires_action": .requiresAction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .eligible: "eligible"
        case .ineligible: "ineligible"
        case .invalid: "invalid"
        case .requiresAction: "requires_action"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementPayoutMethod.UsageStatus {
    public enum Payments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case eligible
        case ineligible
        case invalid
        case requiresAction
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutMethod.UsageStatus {
    public enum Transfers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case eligible
        case ineligible
        case invalid
        case requiresAction
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutMethod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var bankAccountType: Stripe.V2MoneyManagementPayoutMethod.BankAccount.BankAccountType
        public var bankName: String
        public var country: String
        public var last4: String
        public var supportedCurrencies: [String]
        public var branchNumber: String?
        public var financialConnectionsAccount: String?
        public var routingNumber: String?
        public var swiftCode: String?

        public init(
            bankAccountType: Stripe.V2MoneyManagementPayoutMethod.BankAccount.BankAccountType,
            bankName: String,
            country: String,
            last4: String,
            supportedCurrencies: [String],
            branchNumber: String? = nil,
            financialConnectionsAccount: String? = nil,
            routingNumber: String? = nil,
            swiftCode: String? = nil
        ) {
            self.bankAccountType = bankAccountType
            self.bankName = bankName
            self.country = country
            self.last4 = last4
            self.supportedCurrencies = supportedCurrencies
            self.branchNumber = branchNumber
            self.financialConnectionsAccount = financialConnectionsAccount
            self.routingNumber = routingNumber
            self.swiftCode = swiftCode
        }
    }
}

extension Stripe.V2MoneyManagementPayoutMethod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var expMonth: String
        public var expYear: String
        public var fingerprint: String
        public var last4: String
        public var supportedCurrencies: [String]

        public init(expMonth: String, expYear: String, fingerprint: String, last4: String, supportedCurrencies: [String]) {
            self.expMonth = expMonth
            self.expYear = expYear
            self.fingerprint = fingerprint
            self.last4 = last4
            self.supportedCurrencies = supportedCurrencies
        }
    }
}

extension Stripe.V2MoneyManagementPayoutMethod {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementPayoutMethod = "v2.money_management.payout_method"
    }
}

extension Stripe.V2MoneyManagementPayoutMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case card
        case other(String)
    }
}

extension Stripe.V2MoneyManagementPayoutMethod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageStatus: Hashable, Sendable, JSON.Coded {
        public var payments: Stripe.V2MoneyManagementPayoutMethod.UsageStatus.Payments
        public var transfers: Stripe.V2MoneyManagementPayoutMethod.UsageStatus.Transfers

        public init(payments: Stripe.V2MoneyManagementPayoutMethod.UsageStatus.Payments, transfers: Stripe.V2MoneyManagementPayoutMethod.UsageStatus.Transfers) {
            self.payments = payments
            self.transfers = transfers
        }
    }
}
