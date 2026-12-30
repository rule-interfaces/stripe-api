public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementFinancialAccount: Hashable, Sendable, JSON.Coded {
        public var balance: Stripe.V2MoneyManagementFinancialAccount.Balance
        public var country: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementFinancialAccount.Object
        public var status: Stripe.V2MoneyManagementFinancialAccount.Status
        public var type: Stripe.V2MoneyManagementFinancialAccount.TypeValue
        public var displayName: String?
        public var metadata: [String: String]?
        public var other: Stripe.V2MoneyManagementFinancialAccount.Other?
        public var storage: Stripe.V2MoneyManagementFinancialAccount.Storage?

        public init(
            balance: Stripe.V2MoneyManagementFinancialAccount.Balance,
            country: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            status: Stripe.V2MoneyManagementFinancialAccount.Status,
            type: Stripe.V2MoneyManagementFinancialAccount.TypeValue,
            displayName: String? = nil,
            metadata: [String: String]? = nil,
            other: Stripe.V2MoneyManagementFinancialAccount.Other? = nil,
            storage: Stripe.V2MoneyManagementFinancialAccount.Storage? = nil
        ) {
            self.balance = balance
            self.country = country
            self.created = created
            self.id = id
            self.livemode = livemode
            self.status = status
            self.type = type
            self.displayName = displayName
            self.metadata = metadata
            self.other = other
            self.storage = storage
            self.object = .v2MoneyManagementFinancialAccount
        }

        private init(
            balance: Stripe.V2MoneyManagementFinancialAccount.Balance,
            country: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2MoneyManagementFinancialAccount.Object,
            status: Stripe.V2MoneyManagementFinancialAccount.Status,
            type: Stripe.V2MoneyManagementFinancialAccount.TypeValue,
            displayName: String?,
            metadata: [String: String]?,
            other: Stripe.V2MoneyManagementFinancialAccount.Other?,
            storage: Stripe.V2MoneyManagementFinancialAccount.Storage?
        ) {
            self.balance = balance
            self.country = country
            self.created = created
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.type = type
            self.displayName = displayName
            self.metadata = metadata
            self.other = other
            self.storage = storage
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAccount.Balance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Available: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAccount.Balance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundPending: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAccount.Balance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundPending: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAccount.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementFinancialAccount.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closed": .closed
            case "open": .open
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "closed"
        case .open: "open"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAccount.Storage.DepositInsuranceEligibility.BankName {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementFinancialAccount.Storage.DepositInsuranceEligibility.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fdic": .fdic
            case "fdic_passthrough": .fdicPassthrough
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fdic: "fdic"
        case .fdicPassthrough: "fdic_passthrough"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAccount.Storage.DepositInsuranceEligibility {
    public enum BankName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fifthThird = "fifth_third"
    }
}

extension Stripe.V2MoneyManagementFinancialAccount.Storage.DepositInsuranceEligibility {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fdic
        case fdicPassthrough
        case other(String)
    }
}

extension Stripe.V2MoneyManagementFinancialAccount.Storage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DepositInsuranceEligibility: Hashable, Sendable, JSON.Coded {
        public let bankName: Stripe.V2MoneyManagementFinancialAccount.Storage.DepositInsuranceEligibility.BankName
        public var currencies: [String]
        public var type: Stripe.V2MoneyManagementFinancialAccount.Storage.DepositInsuranceEligibility.TypeValue

        public init(currencies: [String], type: Stripe.V2MoneyManagementFinancialAccount.Storage.DepositInsuranceEligibility.TypeValue) {
            self.currencies = currencies
            self.type = type
            self.bankName = .fifthThird
        }

        private init(
            bankName: Stripe.V2MoneyManagementFinancialAccount.Storage.DepositInsuranceEligibility.BankName,
            currencies: [String],
            type: Stripe.V2MoneyManagementFinancialAccount.Storage.DepositInsuranceEligibility.TypeValue
        ) {
            self.bankName = bankName
            self.currencies = currencies
            self.type = type
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAccount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "other": .other
            case "storage": .storage
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .other: "other"
        case .storage: "storage"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balance: Hashable, Sendable, JSON.Coded {
        public var available: [String: Stripe.V2MoneyManagementFinancialAccount.Balance.Available]
        public var inboundPending: [String: Stripe.V2MoneyManagementFinancialAccount.Balance.InboundPending]
        public var outboundPending: [String: Stripe.V2MoneyManagementFinancialAccount.Balance.OutboundPending]

        public init(
            available: [String: Stripe.V2MoneyManagementFinancialAccount.Balance.Available],
            inboundPending: [String: Stripe.V2MoneyManagementFinancialAccount.Balance.InboundPending],
            outboundPending: [String: Stripe.V2MoneyManagementFinancialAccount.Balance.OutboundPending]
        ) {
            self.available = available
            self.inboundPending = inboundPending
            self.outboundPending = outboundPending
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementFinancialAccount = "v2.money_management.financial_account"
    }
}

extension Stripe.V2MoneyManagementFinancialAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Other: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAccount {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case open
        case pending
        case other(String)
    }
}

extension Stripe.V2MoneyManagementFinancialAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Storage: Hashable, Sendable, JSON.Coded {
        public var holdsCurrencies: [String]
        public var depositInsuranceEligibility: [Stripe.V2MoneyManagementFinancialAccount.Storage.DepositInsuranceEligibility]?

        public init(holdsCurrencies: [String], depositInsuranceEligibility: [Stripe.V2MoneyManagementFinancialAccount.Storage.DepositInsuranceEligibility]? = nil) {
            self.holdsCurrencies = holdsCurrencies
            self.depositInsuranceEligibility = depositInsuranceEligibility
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAccount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case other
        case storage
        case otherValue(String)
    }
}
