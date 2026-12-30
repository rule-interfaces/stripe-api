public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementFinancialAddress: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var financialAccount: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementFinancialAddress.Object
        public var settlementCurrency: String
        public var status: Stripe.V2MoneyManagementFinancialAddress.Status
        public let type: Stripe.V2MoneyManagementFinancialAddress.TypeValue
        public var bankAccount: Stripe.V2MoneyManagementFinancialAddress.BankAccount?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            financialAccount: String,
            id: String,
            livemode: Bool,
            settlementCurrency: String,
            status: Stripe.V2MoneyManagementFinancialAddress.Status,
            bankAccount: Stripe.V2MoneyManagementFinancialAddress.BankAccount? = nil
        ) {
            self.created = created
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.settlementCurrency = settlementCurrency
            self.status = status
            self.bankAccount = bankAccount
            self.object = .v2MoneyManagementFinancialAddress
            self.type = .bankAccount
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            financialAccount: String,
            id: String,
            livemode: Bool,
            object: Stripe.V2MoneyManagementFinancialAddress.Object,
            settlementCurrency: String,
            status: Stripe.V2MoneyManagementFinancialAddress.Status,
            type: Stripe.V2MoneyManagementFinancialAddress.TypeValue,
            bankAccount: Stripe.V2MoneyManagementFinancialAddress.BankAccount?
        ) {
            self.created = created
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.object = object
            self.settlementCurrency = settlementCurrency
            self.status = status
            self.type = type
            self.bankAccount = bankAccount
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAddress.BankAccount.Aba {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var city: String
        public var country: String
        public var line1: String
        public var line2: String
        public var postalCode: String
        public var state: String
        public var town: String

        public init(city: String, country: String, line1: String, line2: String, postalCode: String, state: String, town: String) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
            self.town = town
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAddress.BankAccount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aba": .aba
            case "iban": .iban
            case "sort_code": .sortCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aba: "aba"
        case .iban: "iban"
        case .sortCode: "sort_code"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAddress.BankAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aba: Hashable, Sendable, JSON.Coded {
        public var accountNumber: String
        public var routingNumber: String
        public var accountHolderName: String?
        public var address: Stripe.V2MoneyManagementFinancialAddress.BankAccount.Aba.Address?
        public var bankName: String?

        public init(
            accountNumber: String,
            routingNumber: String,
            accountHolderName: String? = nil,
            address: Stripe.V2MoneyManagementFinancialAddress.BankAccount.Aba.Address? = nil,
            bankName: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.routingNumber = routingNumber
            self.accountHolderName = accountHolderName
            self.address = address
            self.bankName = bankName
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAddress.BankAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Iban: Hashable, Sendable, JSON.Coded {
        public var accountHolderName: String
        public var bankName: String
        public var iban: String

        public init(accountHolderName: String, bankName: String, iban: String) {
            self.accountHolderName = accountHolderName
            self.bankName = bankName
            self.iban = iban
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAddress.BankAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SortCode: Hashable, Sendable, JSON.Coded {
        public var accountHolderName: String
        public var accountNumber: String
        public var sortCode: String

        public init(accountHolderName: String, accountNumber: String, sortCode: String) {
            self.accountHolderName = accountHolderName
            self.accountNumber = accountNumber
            self.sortCode = sortCode
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAddress.BankAccount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aba
        case iban
        case sortCode
        case other(String)
    }
}

extension Stripe.V2MoneyManagementFinancialAddress.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementFinancialAddress.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            case "failed": .failed
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .failed: "failed"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAddress.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementFinancialAddress {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var type: Stripe.V2MoneyManagementFinancialAddress.BankAccount.TypeValue
        public var aba: Stripe.V2MoneyManagementFinancialAddress.BankAccount.Aba?
        public var country: String?
        public var iban: Stripe.V2MoneyManagementFinancialAddress.BankAccount.Iban?
        public var sortCode: Stripe.V2MoneyManagementFinancialAddress.BankAccount.SortCode?

        public init(
            currency: String,
            type: Stripe.V2MoneyManagementFinancialAddress.BankAccount.TypeValue,
            aba: Stripe.V2MoneyManagementFinancialAddress.BankAccount.Aba? = nil,
            country: String? = nil,
            iban: Stripe.V2MoneyManagementFinancialAddress.BankAccount.Iban? = nil,
            sortCode: Stripe.V2MoneyManagementFinancialAddress.BankAccount.SortCode? = nil
        ) {
            self.currency = currency
            self.type = type
            self.aba = aba
            self.country = country
            self.iban = iban
            self.sortCode = sortCode
        }
    }
}

extension Stripe.V2MoneyManagementFinancialAddress {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementFinancialAddress = "v2.money_management.financial_address"
    }
}

extension Stripe.V2MoneyManagementFinancialAddress {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case failed
        case pending
        case other(String)
    }
}

extension Stripe.V2MoneyManagementFinancialAddress {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bankAccount = "bank_account"
    }
}
