public import Coder
import Coder_Macros
public import Form
import Form_ISO_4217
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import ISO_4217
public import Interface
import JSON
import JSON_ISO_4217
public import Stripe_Types
public import Stripe_Types_4
public import Stripe_Types_7

extension StripeContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BankAccounts: BankAccounts.Interface, Sendable {
        public protocol Interface {
            func create(
                account: String,
                _ headers: StripeContracts2.Accounts.BankAccounts.Request.CreateHeaders,
                _ request: StripeContracts2.Accounts.BankAccounts.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.ExternalAccount
            func get(account: String, id: String, _ query: StripeContracts2.Accounts.BankAccounts.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ExternalAccount
            func update(
                account: String,
                id: String,
                _ headers: StripeContracts2.Accounts.BankAccounts.Request.UpdateHeaders,
                _ request: StripeContracts2.Accounts.BankAccounts.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.ExternalAccount
            func delete(account: String, id: String) async throws(Stripe.Failure) -> Stripe.DeletedExternalAccount
        }
    }
}

extension StripeContracts2.Accounts.BankAccounts: HTTP.Interface {}

extension StripeContracts2.Accounts.BankAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/accounts"
        \.account
        "bank_accounts"
        HTTP.Header.record(StripeContracts2.Accounts.BankAccounts.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.Accounts.BankAccounts.Request.Create.self)
    }
}

extension StripeContracts2.Accounts.BankAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/accounts"
        \.account
        "bank_accounts"
        \.id
        HTTP.Query.form(StripeContracts2.Accounts.BankAccounts.Request.GetQuery.self)
    }
}

extension StripeContracts2.Accounts.BankAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/accounts"
        \.account
        "bank_accounts"
        \.id
        HTTP.Header.record(StripeContracts2.Accounts.BankAccounts.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts2.Accounts.BankAccounts.Request.Update.self)
    }
}

extension StripeContracts2.Accounts.BankAccounts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/accounts"
        \.account
        "bank_accounts"
        \.id
    }
}

extension StripeContracts2.Accounts.BankAccounts {
    public enum Request {}
}

extension StripeContracts2.Accounts.BankAccounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var bankAccount: StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount?
        public var defaultForCurrency: Bool?
        public var expand: [String]?
        public var externalAccount: String?
        public var metadata: [String: String]?

        public init(
            bankAccount: StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount? = nil,
            defaultForCurrency: Bool? = nil,
            expand: [String]? = nil,
            externalAccount: String? = nil,
            metadata: [String: String]? = nil
        ) {
            self.bankAccount = bankAccount
            self.defaultForCurrency = defaultForCurrency
            self.expand = expand
            self.externalAccount = externalAccount
            self.metadata = metadata
        }
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var accountHolderName: String?
        public var accountHolderType: Stripe.Change<StripeContracts2.Accounts.BankAccounts.Request.Update.AccountHolderType>?
        public var accountType: StripeContracts2.Accounts.BankAccounts.Request.Update.AccountType?
        public var addressCity: String?
        public var addressCountry: String?
        public var addressLine1: String?
        public var addressLine2: String?
        public var addressState: String?
        public var addressZip: String?
        public var defaultForCurrency: Bool?
        public var documents: StripeContracts2.Accounts.BankAccounts.Request.Update.Documents?
        public var expMonth: String?
        public var expYear: String?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var name: String?

        public init(
            accountHolderName: String? = nil,
            accountHolderType: Stripe.Change<StripeContracts2.Accounts.BankAccounts.Request.Update.AccountHolderType>? = nil,
            accountType: StripeContracts2.Accounts.BankAccounts.Request.Update.AccountType? = nil,
            addressCity: String? = nil,
            addressCountry: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressState: String? = nil,
            addressZip: String? = nil,
            defaultForCurrency: Bool? = nil,
            documents: StripeContracts2.Accounts.BankAccounts.Request.Update.Documents? = nil,
            expMonth: String? = nil,
            expYear: String? = nil,
            expand: [String]? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            name: String? = nil
        ) {
            self.accountHolderName = accountHolderName
            self.accountHolderType = accountHolderType
            self.accountType = accountType
            self.addressCity = addressCity
            self.addressCountry = addressCountry
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressState = addressState
            self.addressZip = addressZip
            self.defaultForCurrency = defaultForCurrency
            self.documents = documents
            self.expMonth = expMonth
            self.expYear = expYear
            self.expand = expand
            self.metadata = metadata
            self.name = name
        }
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Accounts.BankAccounts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.Documents {
    @Form(keys: .snake)
    public struct BankAccountOwnershipVerification: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case futsu
        case savings
        case toza
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount {
    @Form(keys: .snake)
    public struct Documents: Hashable, Sendable, Form.Coded {
        public var bankAccountOwnershipVerification: StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.Documents.BankAccountOwnershipVerification?

        public init(
            bankAccountOwnershipVerification: StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.Documents.BankAccountOwnershipVerification? = nil
        ) {
            self.bankAccountOwnershipVerification = bankAccountOwnershipVerification
        }
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.fields, node) {
                    return .externalAccountPayoutBankAccount(value)
                }
                if let value = Stripe.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .externalAccountPayoutBankAccount(let value):
                    try StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.fields.serialize(value, into: &node)

                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount {
    @Form(keys: .snake)
    public struct ExternalAccountPayoutBankAccount: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var country: String
        public var accountHolderName: String?
        public var accountHolderType: StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.AccountHolderType?
        public var accountType: StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.AccountType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var documents: StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.Documents?
        public var object: String?
        public var routingNumber: String?

        public init(
            accountNumber: String,
            country: String,
            accountHolderName: String? = nil,
            accountHolderType: StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.AccountHolderType? = nil,
            accountType: StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.AccountType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            documents: StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.Documents? = nil,
            object: String? = nil,
            routingNumber: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.country = country
            self.accountHolderName = accountHolderName
            self.accountHolderType = accountHolderType
            self.accountType = accountType
            self.currency = currency
            self.documents = documents
            self.object = object
            self.routingNumber = routingNumber
        }
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Create {
    public indirect enum BankAccount: Hashable, Sendable, Form.Coded {
        case externalAccountPayoutBankAccount(StripeContracts2.Accounts.BankAccounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount)
        case text(String)
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Accounts.BankAccounts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Update.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Update.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Update.Documents {
    @Form(keys: .snake)
    public struct BankAccountOwnershipVerification: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Update {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Update {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case futsu
        case savings
        case toza
    }
}

extension StripeContracts2.Accounts.BankAccounts.Request.Update {
    @Form(keys: .snake)
    public struct Documents: Hashable, Sendable, Form.Coded {
        public var bankAccountOwnershipVerification: StripeContracts2.Accounts.BankAccounts.Request.Update.Documents.BankAccountOwnershipVerification?

        public init(bankAccountOwnershipVerification: StripeContracts2.Accounts.BankAccounts.Request.Update.Documents.BankAccountOwnershipVerification? = nil) {
            self.bankAccountOwnershipVerification = bankAccountOwnershipVerification
        }
    }
}
