public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialConnectionsAccount: Hashable, Sendable, JSON.Coded {
        public var category: Stripe.FinancialConnectionsAccount.Category
        public var created: Int64
        public var id: String
        public var institutionName: String
        public var livemode: Bool
        public let object: Stripe.FinancialConnectionsAccount.Object
        public var status: Stripe.FinancialConnectionsAccount.Status
        public var subcategory: Stripe.FinancialConnectionsAccount.Subcategory
        public var supportedPaymentMethodTypes: [Stripe.FinancialConnectionsAccount.SupportedPaymentMethodTypes]
        public var accountHolder: Stripe.BankConnectionsResourceAccountholder?
        public var accountNumbers: [Stripe.BankConnectionsResourceAccountNumberDetails]?
        public var balance: Stripe.BankConnectionsResourceBalance?
        public var balanceRefresh: Stripe.BankConnectionsResourceBalanceRefresh?
        public var displayName: String?
        public var last4: String?
        public var ownership: Stripe.Expandable<Stripe.FinancialConnectionsAccountOwnership>?
        public var ownershipRefresh: Stripe.BankConnectionsResourceOwnershipRefresh?
        public var permissions: [Stripe.FinancialConnectionsAccount.Permissions]?
        public var statusDetails: Stripe.BankConnectionsResourceAccountStatusDetails?
        public var subscriptions: [String]?
        public var transactionRefresh: Stripe.BankConnectionsResourceTransactionRefresh?

        public init(
            category: Stripe.FinancialConnectionsAccount.Category,
            created: Int64,
            id: String,
            institutionName: String,
            livemode: Bool,
            status: Stripe.FinancialConnectionsAccount.Status,
            subcategory: Stripe.FinancialConnectionsAccount.Subcategory,
            supportedPaymentMethodTypes: [Stripe.FinancialConnectionsAccount.SupportedPaymentMethodTypes],
            accountHolder: Stripe.BankConnectionsResourceAccountholder? = nil,
            accountNumbers: [Stripe.BankConnectionsResourceAccountNumberDetails]? = nil,
            balance: Stripe.BankConnectionsResourceBalance? = nil,
            balanceRefresh: Stripe.BankConnectionsResourceBalanceRefresh? = nil,
            displayName: String? = nil,
            last4: String? = nil,
            ownership: Stripe.Expandable<Stripe.FinancialConnectionsAccountOwnership>? = nil,
            ownershipRefresh: Stripe.BankConnectionsResourceOwnershipRefresh? = nil,
            permissions: [Stripe.FinancialConnectionsAccount.Permissions]? = nil,
            statusDetails: Stripe.BankConnectionsResourceAccountStatusDetails? = nil,
            subscriptions: [String]? = nil,
            transactionRefresh: Stripe.BankConnectionsResourceTransactionRefresh? = nil
        ) {
            self.category = category
            self.created = created
            self.id = id
            self.institutionName = institutionName
            self.livemode = livemode
            self.status = status
            self.subcategory = subcategory
            self.supportedPaymentMethodTypes = supportedPaymentMethodTypes
            self.accountHolder = accountHolder
            self.accountNumbers = accountNumbers
            self.balance = balance
            self.balanceRefresh = balanceRefresh
            self.displayName = displayName
            self.last4 = last4
            self.ownership = ownership
            self.ownershipRefresh = ownershipRefresh
            self.permissions = permissions
            self.statusDetails = statusDetails
            self.subscriptions = subscriptions
            self.transactionRefresh = transactionRefresh
            self.object = .financialConnectionsAccount
        }

        private init(
            category: Stripe.FinancialConnectionsAccount.Category,
            created: Int64,
            id: String,
            institutionName: String,
            livemode: Bool,
            object: Stripe.FinancialConnectionsAccount.Object,
            status: Stripe.FinancialConnectionsAccount.Status,
            subcategory: Stripe.FinancialConnectionsAccount.Subcategory,
            supportedPaymentMethodTypes: [Stripe.FinancialConnectionsAccount.SupportedPaymentMethodTypes],
            accountHolder: Stripe.BankConnectionsResourceAccountholder?,
            accountNumbers: [Stripe.BankConnectionsResourceAccountNumberDetails]?,
            balance: Stripe.BankConnectionsResourceBalance?,
            balanceRefresh: Stripe.BankConnectionsResourceBalanceRefresh?,
            displayName: String?,
            last4: String?,
            ownership: Stripe.Expandable<Stripe.FinancialConnectionsAccountOwnership>?,
            ownershipRefresh: Stripe.BankConnectionsResourceOwnershipRefresh?,
            permissions: [Stripe.FinancialConnectionsAccount.Permissions]?,
            statusDetails: Stripe.BankConnectionsResourceAccountStatusDetails?,
            subscriptions: [String]?,
            transactionRefresh: Stripe.BankConnectionsResourceTransactionRefresh?
        ) {
            self.category = category
            self.created = created
            self.id = id
            self.institutionName = institutionName
            self.livemode = livemode
            self.object = object
            self.status = status
            self.subcategory = subcategory
            self.supportedPaymentMethodTypes = supportedPaymentMethodTypes
            self.accountHolder = accountHolder
            self.accountNumbers = accountNumbers
            self.balance = balance
            self.balanceRefresh = balanceRefresh
            self.displayName = displayName
            self.last4 = last4
            self.ownership = ownership
            self.ownershipRefresh = ownershipRefresh
            self.permissions = permissions
            self.statusDetails = statusDetails
            self.subscriptions = subscriptions
            self.transactionRefresh = transactionRefresh
        }
    }
}

extension Stripe.FinancialConnectionsAccount.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cash": .cash
            case "credit": .credit
            case "investment": .investment
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cash: "cash"
        case .credit: "credit"
        case .investment: "investment"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.FinancialConnectionsAccount.Object {
    public var description: String { rawValue }
}

extension Stripe.FinancialConnectionsAccount.Permissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balances": .balances
            case "ownership": .ownership
            case "payment_method": .paymentMethod
            case "transactions": .transactions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balances: "balances"
        case .ownership: "ownership"
        case .paymentMethod: "payment_method"
        case .transactions: "transactions"
        case .other(let value): value
        }
    }
}

extension Stripe.FinancialConnectionsAccount.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disconnected": .disconnected
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disconnected: "disconnected"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Stripe.FinancialConnectionsAccount.Subcategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checking": .checking
            case "credit_card": .creditCard
            case "line_of_credit": .lineOfCredit
            case "mortgage": .mortgage
            case "other": .other
            case "savings": .savings
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "checking"
        case .creditCard: "credit_card"
        case .lineOfCredit: "line_of_credit"
        case .mortgage: "mortgage"
        case .other: "other"
        case .savings: "savings"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.FinancialConnectionsAccount.SupportedPaymentMethodTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "link": .link
            case "us_bank_account": .usBankAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .link: "link"
        case .usBankAccount: "us_bank_account"
        case .other(let value): value
        }
    }
}

extension Stripe.FinancialConnectionsAccount {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cash
        case credit
        case investment
        case other
        case otherValue(String)
    }
}

extension Stripe.FinancialConnectionsAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case financialConnectionsAccount = "financial_connections.account"
    }
}

extension Stripe.FinancialConnectionsAccount {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod
        case transactions
        case other(String)
    }
}

extension Stripe.FinancialConnectionsAccount {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disconnected
        case inactive
        case other(String)
    }
}

extension Stripe.FinancialConnectionsAccount {
    public enum Subcategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case creditCard
        case lineOfCredit
        case mortgage
        case other
        case savings
        case otherValue(String)
    }
}

extension Stripe.FinancialConnectionsAccount {
    public enum SupportedPaymentMethodTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case link
        case usBankAccount
        case other(String)
    }
}
