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
import JSON
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExternalAccounts: ExternalAccounts.Interface, Sendable {
        public protocol Interface {
            func update(
                id: String,
                _ headers: StripeContracts4.ExternalAccounts.Request.UpdateHeaders,
                _ request: StripeContracts4.ExternalAccounts.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.ExternalAccount
        }
    }
}

extension StripeContracts4.ExternalAccounts: HTTP.Interface {}

extension StripeContracts4.ExternalAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/external_accounts"
        \.id
        HTTP.Header.record(StripeContracts4.ExternalAccounts.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts4.ExternalAccounts.Request.Update.self)
    }
}

extension StripeContracts4.ExternalAccounts {
    public enum Request {}
}

extension StripeContracts4.ExternalAccounts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.ExternalAccounts.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var accountHolderName: String?
        public var accountHolderType: Stripe.Change<StripeContracts4.ExternalAccounts.Request.Update.AccountHolderType>?
        public var accountType: StripeContracts4.ExternalAccounts.Request.Update.AccountType?
        public var addressCity: String?
        public var addressCountry: String?
        public var addressLine1: String?
        public var addressLine2: String?
        public var addressState: String?
        public var addressZip: String?
        public var defaultForCurrency: Bool?
        public var documents: StripeContracts4.ExternalAccounts.Request.Update.Documents?
        public var expMonth: String?
        public var expYear: String?
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?
        public var name: String?

        public init(
            accountHolderName: String? = nil,
            accountHolderType: Stripe.Change<StripeContracts4.ExternalAccounts.Request.Update.AccountHolderType>? = nil,
            accountType: StripeContracts4.ExternalAccounts.Request.Update.AccountType? = nil,
            addressCity: String? = nil,
            addressCountry: String? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressState: String? = nil,
            addressZip: String? = nil,
            defaultForCurrency: Bool? = nil,
            documents: StripeContracts4.ExternalAccounts.Request.Update.Documents? = nil,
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

extension StripeContracts4.ExternalAccounts.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.ExternalAccounts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.ExternalAccounts.Request.Update.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts4.ExternalAccounts.Request.Update.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts4.ExternalAccounts.Request.Update.Documents {
    @Form(keys: .snake)
    public struct BankAccountOwnershipVerification: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts4.ExternalAccounts.Request.Update {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts4.ExternalAccounts.Request.Update {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case futsu
        case savings
        case toza
    }
}

extension StripeContracts4.ExternalAccounts.Request.Update {
    @Form(keys: .snake)
    public struct Documents: Hashable, Sendable, Form.Coded {
        public var bankAccountOwnershipVerification: StripeContracts4.ExternalAccounts.Request.Update.Documents.BankAccountOwnershipVerification?

        public init(bankAccountOwnershipVerification: StripeContracts4.ExternalAccounts.Request.Update.Documents.BankAccountOwnershipVerification? = nil) {
            self.bankAccountOwnershipVerification = bankAccountOwnershipVerification
        }
    }
}
