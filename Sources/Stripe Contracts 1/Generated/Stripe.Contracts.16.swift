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

extension StripeContracts1.V2.Core.Vault {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GbBankAccounts: GbBankAccounts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts1.V2.Core.Vault.GbBankAccounts.Reply.List
            func create(
                _ headers: StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.CreateHeaders,
                _ request: StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2CoreVaultGbBankAccount
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2CoreVaultGbBankAccount
            func archive(id: String, _ headers: StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.ArchiveHeaders) async throws(Stripe.Failure) -> Stripe.V2CoreVaultGbBankAccount
            func unarchive(id: String, _ headers: StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.UnarchiveHeaders) async throws(Stripe.Failure) -> Stripe.V2CoreVaultGbBankAccount
        }
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts: HTTP.Interface {}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/vault/gb_bank_accounts"
        HTTP.Query.form(StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/vault/gb_bank_accounts"
        HTTP.Header.record(StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.Create.self)
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/vault/gb_bank_accounts"
        \.id
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/vault/gb_bank_accounts"
        \.id
        "archive"
        HTTP.Header.record(StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.ArchiveHeaders.self)
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/vault/gb_bank_accounts"
        \.id
        "unarchive"
        HTTP.Header.record(StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.UnarchiveHeaders.self)
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts {
    public enum Request {}
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var page: String?

        public init(limit: Int64? = nil, page: String? = nil) {
            self.limit = limit
            self.page = page
        }
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var accountNumber: String?
        public var bankAccountType: StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.Create.BankAccountType?
        public var iban: String?
        public var sortCode: String?

        public init(
            currency: String,
            accountNumber: String? = nil,
            bankAccountType: StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.Create.BankAccountType? = nil,
            iban: String? = nil,
            sortCode: String? = nil
        ) {
            self.currency = currency
            self.accountNumber = accountNumber
            self.bankAccountType = bankAccountType
            self.iban = iban
            self.sortCode = sortCode
        }
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request {
    public struct ArchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request {
    public struct UnarchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts {
    public enum Reply {}
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2CoreVaultGbBankAccount]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2CoreVaultGbBankAccount], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.Create.BankAccountType {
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

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.Create {
    public enum BankAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.ArchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.ArchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.UnarchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Vault.GbBankAccounts.Request.UnarchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
