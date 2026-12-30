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
    public struct UsBankAccounts: UsBankAccounts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts1.V2.Core.Vault.UsBankAccounts.Reply.List
            func create(
                _ headers: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.CreateHeaders,
                _ request: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount
            func update(
                id: String,
                _ headers: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.UpdateHeaders,
                _ request: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount
            func archive(id: String, _ headers: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ArchiveHeaders) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount
            func confirmMicrodeposits(
                id: String,
                _ headers: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ConfirmMicrodepositsHeaders,
                _ request: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ConfirmMicrodeposits
            ) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount
            func sendMicrodeposits(
                id: String,
                _ headers: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.SendMicrodepositsHeaders
            ) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount
            func unarchive(id: String, _ headers: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.UnarchiveHeaders) async throws(Stripe.Failure) -> Stripe.V2CoreVaultUsBankAccount
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts: HTTP.Interface {}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/vault/us_bank_accounts"
        HTTP.Query.form(StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/vault/us_bank_accounts"
        HTTP.Header.record(StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.Create.self)
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/vault/us_bank_accounts"
        \.id
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/vault/us_bank_accounts"
        \.id
        HTTP.Header.record(StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.UpdateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.Update.self)
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/vault/us_bank_accounts"
        \.id
        "archive"
        HTTP.Header.record(StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ArchiveHeaders.self)
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.ConfirmMicrodeposits: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/vault/us_bank_accounts"
        \.id
        "confirm_microdeposits"
        HTTP.Header.record(StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ConfirmMicrodepositsHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ConfirmMicrodeposits.self)
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.SendMicrodeposits: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/vault/us_bank_accounts"
        \.id
        "send_microdeposits"
        HTTP.Header.record(StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.SendMicrodepositsHeaders.self)
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/core/vault/us_bank_accounts"
        \.id
        "unarchive"
        HTTP.Header.record(StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.UnarchiveHeaders.self)
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts {
    public enum Request {}
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var page: String?
        public var verificationStatus: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ListQuery.VerificationStatus?

        public init(limit: Int64? = nil, page: String? = nil, verificationStatus: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ListQuery.VerificationStatus? = nil) {
            self.limit = limit
            self.page = page
            self.verificationStatus = verificationStatus
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountNumber: String
        public var currency: String
        public var bankAccountType: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.Create.BankAccountType?
        public var fedwireRoutingNumber: String?
        public var routingNumber: String?

        public init(
            accountNumber: String,
            currency: String,
            bankAccountType: StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.Create.BankAccountType? = nil,
            fedwireRoutingNumber: String? = nil,
            routingNumber: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.currency = currency
            self.bankAccountType = bankAccountType
            self.fedwireRoutingNumber = fedwireRoutingNumber
            self.routingNumber = routingNumber
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var fedwireRoutingNumber: String?
        public var routingNumber: String?

        public init(fedwireRoutingNumber: String? = nil, routingNumber: String? = nil) {
            self.fedwireRoutingNumber = fedwireRoutingNumber
            self.routingNumber = routingNumber
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request {
    public struct ArchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request {
    public struct ConfirmMicrodepositsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmMicrodeposits: Hashable, Sendable, JSON.Coded {
        public var amounts: [Int64]?
        public var descriptorCode: String?

        public init(amounts: [Int64]? = nil, descriptorCode: String? = nil) {
            self.amounts = amounts
            self.descriptorCode = descriptorCode
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request {
    public struct SendMicrodepositsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request {
    public struct UnarchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts {
    public enum Reply {}
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2CoreVaultUsBankAccount]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2CoreVaultUsBankAccount], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ListQuery.VerificationStatus {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ListQuery {
    public enum VerificationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case awaitingVerification = "awaiting_verification"
        case unverified
        case verificationFailed = "verification_failed"
        case verified
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.Create.BankAccountType {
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

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.Create {
    public enum BankAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ArchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ArchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ConfirmMicrodepositsHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.ConfirmMicrodepositsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.SendMicrodepositsHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.SendMicrodepositsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.UnarchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.Core.Vault.UsBankAccounts.Request.UnarchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
