import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_4

extension StripeContracts1.V2.MoneyManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FinancialAddresses: FinancialAddresses.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.ListQuery
            ) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.FinancialAddresses.Reply.List
            func create(
                _ headers: StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.CreateHeaders,
                _ request: StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementFinancialAddress
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementFinancialAddress
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses: HTTP.Interface {}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/financial_addresses"
        HTTP.Query.form(StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/financial_addresses"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/financial_addresses"
        \.id
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses {
    public enum Request {}
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var financialAccount: String?
        public var limit: Int64?
        public var page: String?

        public init(financialAccount: String? = nil, limit: Int64? = nil, page: String? = nil) {
            self.financialAccount = financialAccount
            self.limit = limit
            self.page = page
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var financialAccount: String
        public let type: StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create.TypeValue
        public var bankAccount: StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create.BankAccount?

        public init(financialAccount: String, bankAccount: StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create.BankAccount? = nil) {
            self.financialAccount = financialAccount
            self.bankAccount = bankAccount
            self.type = .bankAccount
        }

        private init(
            financialAccount: String,
            type: StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create.TypeValue,
            bankAccount: StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create.BankAccount?
        ) {
            self.financialAccount = financialAccount
            self.type = type
            self.bankAccount = bankAccount
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses {
    public enum Reply {}
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2MoneyManagementFinancialAddress]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2MoneyManagementFinancialAddress], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create.BankAccount.Currency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eur": .eur
            case "gbp": .gbp
            case "usd": .usd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eur: "eur"
        case .gbp: "gbp"
        case .usd: "usd"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create.BankAccount {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eur
        case gbp
        case usd
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var currency: StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create.BankAccount.Currency
        public var country: String?

        public init(currency: StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create.BankAccount.Currency, country: String? = nil) {
            self.currency = currency
            self.country = country
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.FinancialAddresses.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bankAccount = "bank_account"
    }
}
