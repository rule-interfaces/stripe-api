public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialConnectionsSession: Hashable, Sendable, JSON.Coded {
        public var accounts: Stripe.FinancialConnectionsSession.Accounts
        public var id: String
        public var livemode: Bool
        public let object: Stripe.FinancialConnectionsSession.Object
        public var permissions: [Stripe.FinancialConnectionsSession.Permissions]
        public var accountHolder: Stripe.BankConnectionsResourceAccountholder?
        public var bankAccountToken: Stripe.Token?
        public var clientSecret: String?
        public var filters: Stripe.BankConnectionsResourceLinkAccountSessionFilters?
        public var limits: Stripe.BankConnectionsResourceLinkAccountSessionLimits?
        public var manualEntry: Stripe.BankConnectionsResourceLinkAccountSessionManualEntry?
        public var prefetch: [Stripe.FinancialConnectionsSession.Prefetch]?
        public var returnUrl: String?

        @inline(never)
        public init(
            accounts: Stripe.FinancialConnectionsSession.Accounts,
            id: String,
            livemode: Bool,
            permissions: [Stripe.FinancialConnectionsSession.Permissions],
            accountHolder: Stripe.BankConnectionsResourceAccountholder? = nil,
            bankAccountToken: Stripe.Token? = nil,
            clientSecret: String? = nil,
            filters: Stripe.BankConnectionsResourceLinkAccountSessionFilters? = nil,
            limits: Stripe.BankConnectionsResourceLinkAccountSessionLimits? = nil,
            manualEntry: Stripe.BankConnectionsResourceLinkAccountSessionManualEntry? = nil,
            prefetch: [Stripe.FinancialConnectionsSession.Prefetch]? = nil,
            returnUrl: String? = nil
        ) {
            self.accounts = accounts
            self.id = id
            self.livemode = livemode
            self.permissions = permissions
            self.accountHolder = accountHolder
            self.bankAccountToken = bankAccountToken
            self.clientSecret = clientSecret
            self.filters = filters
            self.limits = limits
            self.manualEntry = manualEntry
            self.prefetch = prefetch
            self.returnUrl = returnUrl
            self.object = .financialConnectionsSession
        }

        private init(
            accounts: Stripe.FinancialConnectionsSession.Accounts,
            id: String,
            livemode: Bool,
            object: Stripe.FinancialConnectionsSession.Object,
            permissions: [Stripe.FinancialConnectionsSession.Permissions],
            accountHolder: Stripe.BankConnectionsResourceAccountholder?,
            bankAccountToken: Stripe.Token?,
            clientSecret: String?,
            filters: Stripe.BankConnectionsResourceLinkAccountSessionFilters?,
            limits: Stripe.BankConnectionsResourceLinkAccountSessionLimits?,
            manualEntry: Stripe.BankConnectionsResourceLinkAccountSessionManualEntry?,
            prefetch: [Stripe.FinancialConnectionsSession.Prefetch]?,
            returnUrl: String?
        ) {
            self.accounts = accounts
            self.id = id
            self.livemode = livemode
            self.object = object
            self.permissions = permissions
            self.accountHolder = accountHolder
            self.bankAccountToken = bankAccountToken
            self.clientSecret = clientSecret
            self.filters = filters
            self.limits = limits
            self.manualEntry = manualEntry
            self.prefetch = prefetch
            self.returnUrl = returnUrl
        }
    }
}

extension Stripe.FinancialConnectionsSession.Accounts.Object {
    public var description: String { rawValue }
}

extension Stripe.FinancialConnectionsSession.Accounts {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.FinancialConnectionsSession.Object {
    public var description: String { rawValue }
}

extension Stripe.FinancialConnectionsSession.Permissions {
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

extension Stripe.FinancialConnectionsSession.Prefetch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balances": .balances
            case "ownership": .ownership
            case "transactions": .transactions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balances: "balances"
        case .ownership: "ownership"
        case .transactions: "transactions"
        case .other(let value): value
        }
    }
}

extension Stripe.FinancialConnectionsSession {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accounts: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.FinancialConnectionsAccount]
        public var hasMore: Bool
        public let object: Stripe.FinancialConnectionsSession.Accounts.Object
        public var url: String

        public init(data: [Stripe.FinancialConnectionsAccount], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.FinancialConnectionsAccount], hasMore: Bool, object: Stripe.FinancialConnectionsSession.Accounts.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.FinancialConnectionsSession {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case financialConnectionsSession = "financial_connections.session"
    }
}

extension Stripe.FinancialConnectionsSession {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balances
        case ownership
        case paymentMethod
        case transactions
        case other(String)
    }
}

extension Stripe.FinancialConnectionsSession {
    public enum Prefetch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balances
        case ownership
        case transactions
        case other(String)
    }
}
