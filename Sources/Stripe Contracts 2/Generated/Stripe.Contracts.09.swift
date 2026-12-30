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
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_7

extension StripeContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var bankAccounts: StripeContracts2.Accounts.BankAccounts { get }
            var capabilities: StripeContracts2.Accounts.Capabilities { get }
            var externalAccounts: StripeContracts2.Accounts.ExternalAccounts { get }
            var people: StripeContracts2.Accounts.People { get }
            var persons: StripeContracts2.Accounts.Persons { get }
            func list(_ query: StripeContracts2.Accounts.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.Accounts.Reply.List
            func create(_ headers: StripeContracts2.Accounts.Request.CreateHeaders, _ request: StripeContracts2.Accounts.Request.Create) async throws(Stripe.Failure) -> Stripe.Account
            func get(account: String, _ query: StripeContracts2.Accounts.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Account
            func update(account: String, _ headers: StripeContracts2.Accounts.Request.UpdateHeaders, _ request: StripeContracts2.Accounts.Request.Update) async throws(Stripe.Failure) -> Stripe.Account
            func delete(account: String) async throws(Stripe.Failure) -> Stripe.DeletedAccount
            func loginLinks(
                account: String,
                _ headers: StripeContracts2.Accounts.Request.LoginLinksHeaders,
                _ request: StripeContracts2.Accounts.Request.LoginLinks
            ) async throws(Stripe.Failure) -> Stripe.LoginLink
            func reject(account: String, _ headers: StripeContracts2.Accounts.Request.RejectHeaders, _ request: StripeContracts2.Accounts.Request.Reject) async throws(Stripe.Failure) -> Stripe.Account
            func unreject(
                account: String,
                _ headers: StripeContracts2.Accounts.Request.UnrejectHeaders,
                _ request: StripeContracts2.Accounts.Request.Unreject
            ) async throws(Stripe.Failure) -> Stripe.Account
        }
    }
}

extension StripeContracts2.Accounts: HTTP.Interface {}

extension StripeContracts2.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/accounts"
        HTTP.Query.form(StripeContracts2.Accounts.Request.ListQuery.self)
    }
}

extension StripeContracts2.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/accounts"
        HTTP.Header.record(StripeContracts2.Accounts.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.Accounts.Request.Create.self)
    }
}

extension StripeContracts2.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/accounts"
        \.account
        HTTP.Query.form(StripeContracts2.Accounts.Request.GetQuery.self)
    }
}

extension StripeContracts2.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/accounts"
        \.account
        HTTP.Header.record(StripeContracts2.Accounts.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts2.Accounts.Request.Update.self)
    }
}

extension StripeContracts2.Accounts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/accounts"
        \.account
    }
}

extension StripeContracts2.Accounts.LoginLinks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/accounts"
        \.account
        "login_links"
        HTTP.Header.record(StripeContracts2.Accounts.Request.LoginLinksHeaders.self)
        HTTP.Body.form(StripeContracts2.Accounts.Request.LoginLinks.self)
    }
}

extension StripeContracts2.Accounts.Reject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/accounts"
        \.account
        "reject"
        HTTP.Header.record(StripeContracts2.Accounts.Request.RejectHeaders.self)
        HTTP.Body.form(StripeContracts2.Accounts.Request.Reject.self)
    }
}

extension StripeContracts2.Accounts.Unreject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/accounts"
        \.account
        "unreject"
        HTTP.Header.record(StripeContracts2.Accounts.Request.UnrejectHeaders.self)
        HTTP.Body.form(StripeContracts2.Accounts.Request.Unreject.self)
    }
}

extension StripeContracts2.Accounts {
    public enum Request {}
}

extension StripeContracts2.Accounts.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts2.Accounts.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(created: StripeContracts2.Accounts.Request.ListQuery.Created? = nil, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts2.Accounts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var accountToken: String?
        public var bankAccount: StripeContracts2.Accounts.Request.Create.BankAccount?
        public var businessProfile: StripeContracts2.Accounts.Request.Create.BusinessProfile?
        public var businessType: StripeContracts2.Accounts.Request.Create.BusinessType?
        public var capabilities: StripeContracts2.Accounts.Request.Create.Capabilities?
        public var company: StripeContracts2.Accounts.Request.Create.Company?
        public var controller: StripeContracts2.Accounts.Request.Create.Controller?
        public var country: String?
        public var defaultCurrency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var documents: StripeContracts2.Accounts.Request.Create.Documents?
        public var email: String?
        public var expand: [String]?
        public var externalAccount: String?
        public var groups: StripeContracts2.Accounts.Request.Create.Groups?
        public var individual: StripeContracts2.Accounts.Request.Create.Individual?
        public var metadata: Stripe.Change<[String: String]>?
        public var settings: StripeContracts2.Accounts.Request.Create.Settings?
        public var tosAcceptance: StripeContracts2.Accounts.Request.Create.TosAcceptance?
        public var type: StripeContracts2.Accounts.Request.Create.TypeValue?

        @inline(never)
        public init(
            accountToken: String? = nil,
            bankAccount: StripeContracts2.Accounts.Request.Create.BankAccount? = nil,
            businessProfile: StripeContracts2.Accounts.Request.Create.BusinessProfile? = nil,
            businessType: StripeContracts2.Accounts.Request.Create.BusinessType? = nil,
            capabilities: StripeContracts2.Accounts.Request.Create.Capabilities? = nil,
            company: StripeContracts2.Accounts.Request.Create.Company? = nil,
            controller: StripeContracts2.Accounts.Request.Create.Controller? = nil,
            country: String? = nil,
            defaultCurrency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            documents: StripeContracts2.Accounts.Request.Create.Documents? = nil,
            email: String? = nil,
            expand: [String]? = nil,
            externalAccount: String? = nil,
            groups: StripeContracts2.Accounts.Request.Create.Groups? = nil,
            individual: StripeContracts2.Accounts.Request.Create.Individual? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            settings: StripeContracts2.Accounts.Request.Create.Settings? = nil,
            tosAcceptance: StripeContracts2.Accounts.Request.Create.TosAcceptance? = nil,
            type: StripeContracts2.Accounts.Request.Create.TypeValue? = nil
        ) {
            self.accountToken = accountToken
            self.bankAccount = bankAccount
            self.businessProfile = businessProfile
            self.businessType = businessType
            self.capabilities = capabilities
            self.company = company
            self.controller = controller
            self.country = country
            self.defaultCurrency = defaultCurrency
            self.documents = documents
            self.email = email
            self.expand = expand
            self.externalAccount = externalAccount
            self.groups = groups
            self.individual = individual
            self.metadata = metadata
            self.settings = settings
            self.tosAcceptance = tosAcceptance
            self.type = type
        }
    }
}

extension StripeContracts2.Accounts.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Accounts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var accountToken: String?
        public var businessProfile: StripeContracts2.Accounts.Request.Update.BusinessProfile?
        public var businessType: StripeContracts2.Accounts.Request.Update.BusinessType?
        public var capabilities: StripeContracts2.Accounts.Request.Update.Capabilities?
        public var company: StripeContracts2.Accounts.Request.Update.Company?
        public var defaultCurrency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var documents: StripeContracts2.Accounts.Request.Update.Documents?
        public var email: String?
        public var expand: [String]?
        public var externalAccount: String?
        public var groups: StripeContracts2.Accounts.Request.Update.Groups?
        public var individual: StripeContracts2.Accounts.Request.Update.Individual?
        public var metadata: Stripe.Change<[String: String]>?
        public var settings: StripeContracts2.Accounts.Request.Update.Settings?
        public var tosAcceptance: StripeContracts2.Accounts.Request.Update.TosAcceptance?

        @inline(never)
        public init(
            accountToken: String? = nil,
            businessProfile: StripeContracts2.Accounts.Request.Update.BusinessProfile? = nil,
            businessType: StripeContracts2.Accounts.Request.Update.BusinessType? = nil,
            capabilities: StripeContracts2.Accounts.Request.Update.Capabilities? = nil,
            company: StripeContracts2.Accounts.Request.Update.Company? = nil,
            defaultCurrency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            documents: StripeContracts2.Accounts.Request.Update.Documents? = nil,
            email: String? = nil,
            expand: [String]? = nil,
            externalAccount: String? = nil,
            groups: StripeContracts2.Accounts.Request.Update.Groups? = nil,
            individual: StripeContracts2.Accounts.Request.Update.Individual? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            settings: StripeContracts2.Accounts.Request.Update.Settings? = nil,
            tosAcceptance: StripeContracts2.Accounts.Request.Update.TosAcceptance? = nil
        ) {
            self.accountToken = accountToken
            self.businessProfile = businessProfile
            self.businessType = businessType
            self.capabilities = capabilities
            self.company = company
            self.defaultCurrency = defaultCurrency
            self.documents = documents
            self.email = email
            self.expand = expand
            self.externalAccount = externalAccount
            self.groups = groups
            self.individual = individual
            self.metadata = metadata
            self.settings = settings
            self.tosAcceptance = tosAcceptance
        }
    }
}

extension StripeContracts2.Accounts.Request {
    public struct LoginLinksHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Request {
    @Form(keys: .snake)
    public struct LoginLinks: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Accounts.Request {
    public struct RejectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Request {
    @Form(keys: .snake)
    public struct Reject: Hashable, Sendable, Form.Coded {
        public var reason: StripeContracts2.Accounts.Request.Reject.Reason
        public var expand: [String]?
        public var payoutsAction: StripeContracts2.Accounts.Request.Reject.PayoutsAction?

        public init(reason: StripeContracts2.Accounts.Request.Reject.Reason, expand: [String]? = nil, payoutsAction: StripeContracts2.Accounts.Request.Reject.PayoutsAction? = nil) {
            self.reason = reason
            self.expand = expand
            self.payoutsAction = payoutsAction
        }
    }
}

extension StripeContracts2.Accounts.Request {
    public struct UnrejectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Request {
    @Form(keys: .snake)
    public struct Unreject: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Accounts {
    public enum Reply {}
}

extension StripeContracts2.Accounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Account]
        public var hasMore: Bool
        public let object: StripeContracts2.Accounts.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Account], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Account], hasMore: Bool, object: StripeContracts2.Accounts.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.Accounts.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts2.Accounts.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts2.Accounts.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts2.Accounts.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
        public var gt: Int64?
        public var gte: Int64?
        public var lt: Int64?
        public var lte: Int64?

        public init(gt: Int64? = nil, gte: Int64? = nil, lt: Int64? = nil, lte: Int64? = nil) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts2.Accounts.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts2.Accounts.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts2.Accounts.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts2.Accounts.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Accounts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.AccountHolderType {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.AccountType {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.Documents {
    @Form(keys: .snake)
    public struct BankAccountOwnershipVerification: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount {
    public enum AccountHolderType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case individual
    }
}

extension StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount {
    public enum AccountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case checking
        case futsu
        case savings
        case toza
    }
}

extension StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount {
    @Form(keys: .snake)
    public struct Documents: Hashable, Sendable, Form.Coded {
        public var bankAccountOwnershipVerification: StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.Documents.BankAccountOwnershipVerification?

        public init(bankAccountOwnershipVerification: StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.Documents.BankAccountOwnershipVerification? = nil) {
            self.bankAccountOwnershipVerification = bankAccountOwnershipVerification
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.BankAccount {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.fields, node) { return .externalAccountPayoutBankAccount(value) }
                if let value = Stripe.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .externalAccountPayoutBankAccount(let value): try StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts2.Accounts.Request.Create.BankAccount {
    @Form(keys: .snake)
    public struct ExternalAccountPayoutBankAccount: Hashable, Sendable, Form.Coded {
        public var accountNumber: String
        public var country: String
        public var accountHolderName: String?
        public var accountHolderType: StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.AccountHolderType?
        public var accountType: StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.AccountType?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var documents: StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.Documents?
        public var object: String?
        public var routingNumber: String?

        public init(
            accountNumber: String,
            country: String,
            accountHolderName: String? = nil,
            accountHolderType: StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.AccountHolderType? = nil,
            accountType: StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.AccountType? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            documents: StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount.Documents? = nil,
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

extension StripeContracts2.Accounts.Request.Create.BusinessProfile.MinorityOwnedBusinessDesignation {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.BusinessProfile {
    @Form(keys: .snake)
    public struct AnnualRevenue: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var fiscalYearEnd: String

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, fiscalYearEnd: String) {
            self.amount = amount
            self.currency = currency
            self.fiscalYearEnd = fiscalYearEnd
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.BusinessProfile {
    public enum MinorityOwnedBusinessDesignation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lgbtqiOwnedBusiness = "lgbtqi_owned_business"
        case minorityOwnedBusiness = "minority_owned_business"
        case noneOfTheseApply = "none_of_these_apply"
        case preferNotToAnswer = "prefer_not_to_answer"
        case womenOwnedBusiness = "women_owned_business"
    }
}

extension StripeContracts2.Accounts.Request.Create.BusinessProfile {
    @Form(keys: .snake)
    public struct MonthlyEstimatedRevenue: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.BusinessProfile {
    @Form(keys: .snake)
    public struct SupportAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.BusinessType {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct AcssDebitPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct AffirmPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct AfterpayClearpayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct AlmaPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct AmazonPayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct AppDistribution: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct AuBecsDebitPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct BacsDebitPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct BancontactPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct BankTransferPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct BilliePayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct BizumPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct BlikPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct BlikRecurringPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct BoletoPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct CardIssuing: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct CardPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct CartesBancairesPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct CashappPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct CryptoPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct EpsPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct FpxPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct GbBankTransferPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct GiropayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct GrabpayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct IdealPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct IndiaInternationalPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct JcbPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct JpBankTransferPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct KakaoPayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct KlarnaPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct KonbiniPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct KrCardPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct LegacyPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct LinkPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct MbWayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct MobilepayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct MultibancoPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct MxBankTransferPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct NaverPayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct NzBankAccountBecsDebitPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct OxxoPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct P24Payments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct PayByBankPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct PaycoPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct PaynowPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct PaypayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct PaytoPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct PixPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct PromptpayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct RevolutPayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct SamsungPayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct SatispayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct ScalapayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct SepaBankTransferPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct SepaDebitPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct SequraPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct SofortPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct SunbitPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct SwishPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct TaxReportingUs1099K: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct TaxReportingUs1099Misc: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct Transfers: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct Treasury: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct TwintPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct UpiPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct UsBankAccountAchPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct UsBankTransferPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct VippsPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct WeroPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Capabilities {
    @Form(keys: .snake)
    public struct ZipPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Company.OwnershipExemptionReason {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Company.Structure {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Company.Verification {
    @Form(keys: .snake)
    public struct Document: Hashable, Sendable, Form.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Company {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Company {
    @Form(keys: .snake)
    public struct AddressKana: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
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

extension StripeContracts2.Accounts.Request.Create.Company {
    @Form(keys: .snake)
    public struct AddressKanji: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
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

extension StripeContracts2.Accounts.Request.Create.Company {
    @Form(keys: .snake)
    public struct AdministrativeAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Company {
    @Form(keys: .snake)
    public struct DirectorshipDeclaration: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Company {
    @Form(keys: .snake)
    public struct OwnershipDeclaration: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Company {
    public enum OwnershipExemptionReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case qualifiedEntityExceedsOwnershipThreshold = "qualified_entity_exceeds_ownership_threshold"
        case qualifiesAsFinancialInstitution = "qualifies_as_financial_institution"
    }
}

extension StripeContracts2.Accounts.Request.Create.Company {
    @Form(keys: .snake)
    public struct PhysicalAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Company {
    @Form(keys: .snake)
    public struct PrincipalPlaceOfBusiness: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Company {
    @Form(keys: .snake)
    public struct RegistrationDate: Hashable, Sendable, Form.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Company {
    @Form(keys: .snake)
    public struct RepresentativeDeclaration: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Company {
    public enum Structure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case freeZoneEstablishment = "free_zone_establishment"
        case freeZoneLlc = "free_zone_llc"
        case governmentInstrumentality = "government_instrumentality"
        case governmentalUnit = "governmental_unit"
        case incorporatedNonProfit = "incorporated_non_profit"
        case incorporatedPartnership = "incorporated_partnership"
        case limitedLiabilityPartnership = "limited_liability_partnership"
        case llc
        case multiMemberLlc = "multi_member_llc"
        case privateCompany = "private_company"
        case privateCorporation = "private_corporation"
        case privatePartnership = "private_partnership"
        case publicCompany = "public_company"
        case publicCorporation = "public_corporation"
        case publicPartnership = "public_partnership"
        case registeredCharity = "registered_charity"
        case singleMemberLlc = "single_member_llc"
        case soleEstablishment = "sole_establishment"
        case soleProprietorship = "sole_proprietorship"
        case taxExemptGovernmentInstrumentality = "tax_exempt_government_instrumentality"
        case unincorporatedAssociation = "unincorporated_association"
        case unincorporatedNonProfit = "unincorporated_non_profit"
        case unincorporatedPartnership = "unincorporated_partnership"
    }
}

extension StripeContracts2.Accounts.Request.Create.Company {
    @Form(keys: .snake)
    public struct Verification: Hashable, Sendable, Form.Coded {
        public var document: StripeContracts2.Accounts.Request.Create.Company.Verification.Document?

        public init(document: StripeContracts2.Accounts.Request.Create.Company.Verification.Document? = nil) {
            self.document = document
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Controller.Fees.Payer {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Controller.Fees {
    public enum Payer: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case application
    }
}

extension StripeContracts2.Accounts.Request.Create.Controller.Losses.Payments {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Controller.Losses {
    public enum Payments: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case application
        case stripe
    }
}

extension StripeContracts2.Accounts.Request.Create.Controller.RequirementCollection {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Controller.StripeDashboard.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Controller.StripeDashboard {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case express
        case full
        case none
    }
}

extension StripeContracts2.Accounts.Request.Create.Controller {
    @Form(keys: .snake)
    public struct Fees: Hashable, Sendable, Form.Coded {
        public var payer: StripeContracts2.Accounts.Request.Create.Controller.Fees.Payer?

        public init(payer: StripeContracts2.Accounts.Request.Create.Controller.Fees.Payer? = nil) {
            self.payer = payer
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Controller {
    @Form(keys: .snake)
    public struct Losses: Hashable, Sendable, Form.Coded {
        public var payments: StripeContracts2.Accounts.Request.Create.Controller.Losses.Payments?

        public init(payments: StripeContracts2.Accounts.Request.Create.Controller.Losses.Payments? = nil) {
            self.payments = payments
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Controller {
    public enum RequirementCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case application
        case stripe
    }
}

extension StripeContracts2.Accounts.Request.Create.Controller {
    @Form(keys: .snake)
    public struct StripeDashboard: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts2.Accounts.Request.Create.Controller.StripeDashboard.TypeValue?

        public init(type: StripeContracts2.Accounts.Request.Create.Controller.StripeDashboard.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Documents.ProofOfRegistration {
    @Form(keys: .snake)
    public struct Signer: Hashable, Sendable, Form.Coded {
        public var person: String?

        public init(person: String? = nil) {
            self.person = person
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Documents.ProofOfUltimateBeneficialOwnership {
    @Form(keys: .snake)
    public struct Signer: Hashable, Sendable, Form.Coded {
        public var person: String?

        public init(person: String? = nil) {
            self.person = person
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Documents {
    @Form(keys: .snake)
    public struct BankAccountOwnershipVerification: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Documents {
    @Form(keys: .snake)
    public struct CompanyLicense: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Documents {
    @Form(keys: .snake)
    public struct CompanyMemorandumOfAssociation: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Documents {
    @Form(keys: .snake)
    public struct CompanyMinisterialDecree: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Documents {
    @Form(keys: .snake)
    public struct CompanyRegistrationVerification: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Documents {
    @Form(keys: .snake)
    public struct CompanyTaxIdVerification: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Documents {
    @Form(keys: .snake)
    public struct ProofOfAddress: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Documents {
    @Form(keys: .snake)
    public struct ProofOfBusinessPresence: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Documents {
    @Form(keys: .snake)
    public struct ProofOfRegistration: Hashable, Sendable, Form.Coded {
        public var files: [String]?
        public var signer: StripeContracts2.Accounts.Request.Create.Documents.ProofOfRegistration.Signer?

        public init(files: [String]? = nil, signer: StripeContracts2.Accounts.Request.Create.Documents.ProofOfRegistration.Signer? = nil) {
            self.files = files
            self.signer = signer
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Documents {
    @Form(keys: .snake)
    public struct ProofOfUltimateBeneficialOwnership: Hashable, Sendable, Form.Coded {
        public var files: [String]?
        public var signer: StripeContracts2.Accounts.Request.Create.Documents.ProofOfUltimateBeneficialOwnership.Signer?

        public init(files: [String]? = nil, signer: StripeContracts2.Accounts.Request.Create.Documents.ProofOfUltimateBeneficialOwnership.Signer? = nil) {
            self.files = files
            self.signer = signer
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Individual.PoliticalExposure {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Individual.Verification {
    @Form(keys: .snake)
    public struct AdditionalDocument: Hashable, Sendable, Form.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Individual.Verification {
    @Form(keys: .snake)
    public struct Document: Hashable, Sendable, Form.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Individual {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Individual {
    @Form(keys: .snake)
    public struct AddressKana: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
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

extension StripeContracts2.Accounts.Request.Create.Individual {
    @Form(keys: .snake)
    public struct AddressKanji: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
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

extension StripeContracts2.Accounts.Request.Create.Individual {
    @Form(keys: .snake)
    public struct Dob: Hashable, Sendable, Form.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Individual {
    public enum PoliticalExposure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case existing
        case none
    }
}

extension StripeContracts2.Accounts.Request.Create.Individual {
    @Form(keys: .snake)
    public struct RegisteredAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Individual {
    @Form(keys: .snake)
    public struct Relationship: Hashable, Sendable, Form.Coded {
        public var director: Bool?
        public var executive: Bool?
        public var owner: Bool?
        public var percentOwnership: Stripe.Change<Double>?
        public var title: String?

        public init(director: Bool? = nil, executive: Bool? = nil, owner: Bool? = nil, percentOwnership: Stripe.Change<Double>? = nil, title: String? = nil) {
            self.director = director
            self.executive = executive
            self.owner = owner
            self.percentOwnership = percentOwnership
            self.title = title
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Individual {
    @Form(keys: .snake)
    public struct Verification: Hashable, Sendable, Form.Coded {
        public var additionalDocument: StripeContracts2.Accounts.Request.Create.Individual.Verification.AdditionalDocument?
        public var document: StripeContracts2.Accounts.Request.Create.Individual.Verification.Document?

        public init(
            additionalDocument: StripeContracts2.Accounts.Request.Create.Individual.Verification.AdditionalDocument? = nil,
            document: StripeContracts2.Accounts.Request.Create.Individual.Verification.Document? = nil
        ) {
            self.additionalDocument = additionalDocument
            self.document = document
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.CardIssuing {
    @Form(keys: .snake)
    public struct TosAcceptance: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: Stripe.Change<String>?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: Stripe.Change<String>? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.CardPayments {
    @Form(keys: .snake)
    public struct DeclineOn: Hashable, Sendable, Form.Coded {
        public var avsFailure: Bool?
        public var cvcFailure: Bool?

        public init(avsFailure: Bool? = nil, cvcFailure: Bool? = nil) {
            self.avsFailure = avsFailure
            self.cvcFailure = cvcFailure
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.Invoices.HostedPaymentMethodSave {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Settings.Invoices {
    public enum HostedPaymentMethodSave: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
        case offer
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule.DelayDays {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .minimum(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .minimum(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule.Interval {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule.WeeklyAnchor {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule.WeeklyPayoutDays {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule {
    public indirect enum DelayDays: Hashable, Sendable, Form.Coded {
        case minimum(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case daily
        case manual
        case monthly
        case weekly
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule {
    public enum WeeklyAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case friday
        case monday
        case saturday
        case sunday
        case thursday
        case tuesday
        case wednesday
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule {
    public enum WeeklyPayoutDays: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case friday
        case monday
        case thursday
        case tuesday
        case wednesday
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.Payouts {
    @Form(keys: .snake)
    public struct Schedule: Hashable, Sendable, Form.Coded {
        public var delayDays: StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule.DelayDays?
        public var interval: StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule.Interval?
        public var monthlyAnchor: Int64?
        public var monthlyPayoutDays: [Int64]?
        public var weeklyAnchor: StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule.WeeklyAnchor?
        public var weeklyPayoutDays: [StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule.WeeklyPayoutDays]?

        public init(
            delayDays: StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule.DelayDays? = nil,
            interval: StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule.Interval? = nil,
            monthlyAnchor: Int64? = nil,
            monthlyPayoutDays: [Int64]? = nil,
            weeklyAnchor: StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule.WeeklyAnchor? = nil,
            weeklyPayoutDays: [StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule.WeeklyPayoutDays]? = nil
        ) {
            self.delayDays = delayDays
            self.interval = interval
            self.monthlyAnchor = monthlyAnchor
            self.monthlyPayoutDays = monthlyPayoutDays
            self.weeklyAnchor = weeklyAnchor
            self.weeklyPayoutDays = weeklyPayoutDays
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.GoodsType {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.Site.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.Site {
    @Form(keys: .snake)
    public struct InDevelopment: Hashable, Sendable, Form.Coded {
        public var password: String
        public var username: String?

        public init(password: String, username: String? = nil) {
            self.password = password
            self.username = username
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.Site {
    @Form(keys: .snake)
    public struct Restricted: Hashable, Sendable, Form.Coded {
        public var paymentFlowFile: String?

        public init(paymentFlowFile: String? = nil) {
            self.paymentFlowFile = paymentFlowFile
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.Site {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessible
        case inDevelopment = "in_development"
        case restricted
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments {
    public enum GoodsType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case digitalContent = "digital_content"
        case other
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments {
    @Form(keys: .snake)
    public struct Site: Hashable, Sendable, Form.Coded {
        public var accessible: [String: String]?
        public var inDevelopment: StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.Site.InDevelopment?
        public var restricted: StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.Site.Restricted?
        public var type: StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.Site.TypeValue?

        public init(
            accessible: [String: String]? = nil,
            inDevelopment: StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.Site.InDevelopment? = nil,
            restricted: StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.Site.Restricted? = nil,
            type: StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.Site.TypeValue? = nil
        ) {
            self.accessible = accessible
            self.inDevelopment = inDevelopment
            self.restricted = restricted
            self.type = type
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings.Treasury {
    @Form(keys: .snake)
    public struct TosAcceptance: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: Stripe.Change<String>?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: Stripe.Change<String>? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings {
    @Form(keys: .snake)
    public struct BacsDebitPayments: Hashable, Sendable, Form.Coded {
        public var displayName: String?

        public init(displayName: String? = nil) {
            self.displayName = displayName
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings {
    @Form(keys: .snake)
    public struct Branding: Hashable, Sendable, Form.Coded {
        public var icon: String?
        public var logo: String?
        public var primaryColor: String?
        public var secondaryColor: String?

        public init(icon: String? = nil, logo: String? = nil, primaryColor: String? = nil, secondaryColor: String? = nil) {
            self.icon = icon
            self.logo = logo
            self.primaryColor = primaryColor
            self.secondaryColor = secondaryColor
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings {
    @Form(keys: .snake)
    public struct CardIssuing: Hashable, Sendable, Form.Coded {
        public var tosAcceptance: StripeContracts2.Accounts.Request.Create.Settings.CardIssuing.TosAcceptance?

        public init(tosAcceptance: StripeContracts2.Accounts.Request.Create.Settings.CardIssuing.TosAcceptance? = nil) {
            self.tosAcceptance = tosAcceptance
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings {
    @Form(keys: .snake)
    public struct CardPayments: Hashable, Sendable, Form.Coded {
        public var declineOn: StripeContracts2.Accounts.Request.Create.Settings.CardPayments.DeclineOn?
        public var statementDescriptorPrefix: String?
        public var statementDescriptorPrefixKana: Stripe.Change<String>?
        public var statementDescriptorPrefixKanji: Stripe.Change<String>?

        public init(
            declineOn: StripeContracts2.Accounts.Request.Create.Settings.CardPayments.DeclineOn? = nil,
            statementDescriptorPrefix: String? = nil,
            statementDescriptorPrefixKana: Stripe.Change<String>? = nil,
            statementDescriptorPrefixKanji: Stripe.Change<String>? = nil
        ) {
            self.declineOn = declineOn
            self.statementDescriptorPrefix = statementDescriptorPrefix
            self.statementDescriptorPrefixKana = statementDescriptorPrefixKana
            self.statementDescriptorPrefixKanji = statementDescriptorPrefixKanji
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings {
    @Form(keys: .snake)
    public struct Invoices: Hashable, Sendable, Form.Coded {
        public var hostedPaymentMethodSave: StripeContracts2.Accounts.Request.Create.Settings.Invoices.HostedPaymentMethodSave?

        public init(hostedPaymentMethodSave: StripeContracts2.Accounts.Request.Create.Settings.Invoices.HostedPaymentMethodSave? = nil) {
            self.hostedPaymentMethodSave = hostedPaymentMethodSave
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings {
    @Form(keys: .snake)
    public struct Payments: Hashable, Sendable, Form.Coded {
        public var statementDescriptor: String?
        public var statementDescriptorKana: String?
        public var statementDescriptorKanji: String?

        public init(statementDescriptor: String? = nil, statementDescriptorKana: String? = nil, statementDescriptorKanji: String? = nil) {
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorKana = statementDescriptorKana
            self.statementDescriptorKanji = statementDescriptorKanji
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings {
    @Form(keys: .snake)
    public struct Payouts: Hashable, Sendable, Form.Coded {
        public var debitNegativeBalances: Bool?
        public var schedule: StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule?
        public var statementDescriptor: String?

        public init(debitNegativeBalances: Bool? = nil, schedule: StripeContracts2.Accounts.Request.Create.Settings.Payouts.Schedule? = nil, statementDescriptor: String? = nil) {
            self.debitNegativeBalances = debitNegativeBalances
            self.schedule = schedule
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings {
    @Form(keys: .snake)
    public struct PaypayPayments: Hashable, Sendable, Form.Coded {
        public var additionalFiles: [String]?
        public var goodsType: StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.GoodsType?
        public var site: StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.Site?

        public init(
            additionalFiles: [String]? = nil,
            goodsType: StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.GoodsType? = nil,
            site: StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments.Site? = nil
        ) {
            self.additionalFiles = additionalFiles
            self.goodsType = goodsType
            self.site = site
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings {
    @Form(keys: .snake)
    public struct SepaDebitPayments: Hashable, Sendable, Form.Coded {
        public var creditorId: String?

        public init(creditorId: String? = nil) {
            self.creditorId = creditorId
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.Settings {
    @Form(keys: .snake)
    public struct Treasury: Hashable, Sendable, Form.Coded {
        public var tosAcceptance: StripeContracts2.Accounts.Request.Create.Settings.Treasury.TosAcceptance?

        public init(tosAcceptance: StripeContracts2.Accounts.Request.Create.Settings.Treasury.TosAcceptance? = nil) {
            self.tosAcceptance = tosAcceptance
        }
    }
}

extension StripeContracts2.Accounts.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Create {
    public indirect enum BankAccount: Hashable, Sendable, Form.Coded {
        case externalAccountPayoutBankAccount(StripeContracts2.Accounts.Request.Create.BankAccount.ExternalAccountPayoutBankAccount)
        case text(String)
    }
}

extension StripeContracts2.Accounts.Request.Create {
    @Form(keys: .snake)
    public struct BusinessProfile: Hashable, Sendable, Form.Coded {
        public var annualRevenue: StripeContracts2.Accounts.Request.Create.BusinessProfile.AnnualRevenue?
        public var estimatedWorkerCount: Int64?
        public var mcc: String?
        public var minorityOwnedBusinessDesignation: [StripeContracts2.Accounts.Request.Create.BusinessProfile.MinorityOwnedBusinessDesignation]?
        public var monthlyEstimatedRevenue: StripeContracts2.Accounts.Request.Create.BusinessProfile.MonthlyEstimatedRevenue?
        public var name: String?
        public var productDescription: String?
        public var specifiedCommercialTransactionsActUrl: Stripe.Change<String>?
        public var supportAddress: StripeContracts2.Accounts.Request.Create.BusinessProfile.SupportAddress?
        public var supportEmail: String?
        public var supportPhone: String?
        public var supportUrl: Stripe.Change<String>?
        public var url: String?

        public init(
            annualRevenue: StripeContracts2.Accounts.Request.Create.BusinessProfile.AnnualRevenue? = nil,
            estimatedWorkerCount: Int64? = nil,
            mcc: String? = nil,
            minorityOwnedBusinessDesignation: [StripeContracts2.Accounts.Request.Create.BusinessProfile.MinorityOwnedBusinessDesignation]? = nil,
            monthlyEstimatedRevenue: StripeContracts2.Accounts.Request.Create.BusinessProfile.MonthlyEstimatedRevenue? = nil,
            name: String? = nil,
            productDescription: String? = nil,
            specifiedCommercialTransactionsActUrl: Stripe.Change<String>? = nil,
            supportAddress: StripeContracts2.Accounts.Request.Create.BusinessProfile.SupportAddress? = nil,
            supportEmail: String? = nil,
            supportPhone: String? = nil,
            supportUrl: Stripe.Change<String>? = nil,
            url: String? = nil
        ) {
            self.annualRevenue = annualRevenue
            self.estimatedWorkerCount = estimatedWorkerCount
            self.mcc = mcc
            self.minorityOwnedBusinessDesignation = minorityOwnedBusinessDesignation
            self.monthlyEstimatedRevenue = monthlyEstimatedRevenue
            self.name = name
            self.productDescription = productDescription
            self.specifiedCommercialTransactionsActUrl = specifiedCommercialTransactionsActUrl
            self.supportAddress = supportAddress
            self.supportEmail = supportEmail
            self.supportPhone = supportPhone
            self.supportUrl = supportUrl
            self.url = url
        }
    }
}

extension StripeContracts2.Accounts.Request.Create {
    public enum BusinessType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case governmentEntity = "government_entity"
        case individual
        case nonProfit = "non_profit"
    }
}

extension StripeContracts2.Accounts.Request.Create {
    @Form(keys: .snake)
    public struct Capabilities: Hashable, Sendable, Form.Coded {
        public var acssDebitPayments: StripeContracts2.Accounts.Request.Create.Capabilities.AcssDebitPayments?
        public var affirmPayments: StripeContracts2.Accounts.Request.Create.Capabilities.AffirmPayments?
        public var afterpayClearpayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.AfterpayClearpayPayments?
        public var almaPayments: StripeContracts2.Accounts.Request.Create.Capabilities.AlmaPayments?
        public var amazonPayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.AmazonPayPayments?
        public var appDistribution: StripeContracts2.Accounts.Request.Create.Capabilities.AppDistribution?
        public var auBecsDebitPayments: StripeContracts2.Accounts.Request.Create.Capabilities.AuBecsDebitPayments?
        public var bacsDebitPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BacsDebitPayments?
        public var bancontactPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BancontactPayments?
        public var bankTransferPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BankTransferPayments?
        public var billiePayments: StripeContracts2.Accounts.Request.Create.Capabilities.BilliePayments?
        public var bizumPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BizumPayments?
        public var blikPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BlikPayments?
        public var blikRecurringPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BlikRecurringPayments?
        public var boletoPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BoletoPayments?
        public var cardIssuing: StripeContracts2.Accounts.Request.Create.Capabilities.CardIssuing?
        public var cardPayments: StripeContracts2.Accounts.Request.Create.Capabilities.CardPayments?
        public var cartesBancairesPayments: StripeContracts2.Accounts.Request.Create.Capabilities.CartesBancairesPayments?
        public var cashappPayments: StripeContracts2.Accounts.Request.Create.Capabilities.CashappPayments?
        public var cryptoPayments: StripeContracts2.Accounts.Request.Create.Capabilities.CryptoPayments?
        public var epsPayments: StripeContracts2.Accounts.Request.Create.Capabilities.EpsPayments?
        public var fpxPayments: StripeContracts2.Accounts.Request.Create.Capabilities.FpxPayments?
        public var gbBankTransferPayments: StripeContracts2.Accounts.Request.Create.Capabilities.GbBankTransferPayments?
        public var giropayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.GiropayPayments?
        public var grabpayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.GrabpayPayments?
        public var idealPayments: StripeContracts2.Accounts.Request.Create.Capabilities.IdealPayments?
        public var indiaInternationalPayments: StripeContracts2.Accounts.Request.Create.Capabilities.IndiaInternationalPayments?
        public var jcbPayments: StripeContracts2.Accounts.Request.Create.Capabilities.JcbPayments?
        public var jpBankTransferPayments: StripeContracts2.Accounts.Request.Create.Capabilities.JpBankTransferPayments?
        public var kakaoPayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.KakaoPayPayments?
        public var klarnaPayments: StripeContracts2.Accounts.Request.Create.Capabilities.KlarnaPayments?
        public var konbiniPayments: StripeContracts2.Accounts.Request.Create.Capabilities.KonbiniPayments?
        public var krCardPayments: StripeContracts2.Accounts.Request.Create.Capabilities.KrCardPayments?
        public var legacyPayments: StripeContracts2.Accounts.Request.Create.Capabilities.LegacyPayments?
        public var linkPayments: StripeContracts2.Accounts.Request.Create.Capabilities.LinkPayments?
        public var mbWayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.MbWayPayments?
        public var mobilepayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.MobilepayPayments?
        public var multibancoPayments: StripeContracts2.Accounts.Request.Create.Capabilities.MultibancoPayments?
        public var mxBankTransferPayments: StripeContracts2.Accounts.Request.Create.Capabilities.MxBankTransferPayments?
        public var naverPayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.NaverPayPayments?
        public var nzBankAccountBecsDebitPayments: StripeContracts2.Accounts.Request.Create.Capabilities.NzBankAccountBecsDebitPayments?
        public var oxxoPayments: StripeContracts2.Accounts.Request.Create.Capabilities.OxxoPayments?
        public var p24Payments: StripeContracts2.Accounts.Request.Create.Capabilities.P24Payments?
        public var payByBankPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PayByBankPayments?
        public var paycoPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PaycoPayments?
        public var paynowPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PaynowPayments?
        public var paypayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PaypayPayments?
        public var paytoPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PaytoPayments?
        public var pixPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PixPayments?
        public var promptpayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PromptpayPayments?
        public var revolutPayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.RevolutPayPayments?
        public var samsungPayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SamsungPayPayments?
        public var satispayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SatispayPayments?
        public var scalapayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.ScalapayPayments?
        public var sepaBankTransferPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SepaBankTransferPayments?
        public var sepaDebitPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SepaDebitPayments?
        public var sequraPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SequraPayments?
        public var sofortPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SofortPayments?
        public var sunbitPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SunbitPayments?
        public var swishPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SwishPayments?
        @Named("tax_reporting_us_1099_k")
        public var taxReportingUs1099K: StripeContracts2.Accounts.Request.Create.Capabilities.TaxReportingUs1099K?
        @Named("tax_reporting_us_1099_misc")
        public var taxReportingUs1099Misc: StripeContracts2.Accounts.Request.Create.Capabilities.TaxReportingUs1099Misc?
        public var transfers: StripeContracts2.Accounts.Request.Create.Capabilities.Transfers?
        public var treasury: StripeContracts2.Accounts.Request.Create.Capabilities.Treasury?
        public var twintPayments: StripeContracts2.Accounts.Request.Create.Capabilities.TwintPayments?
        public var upiPayments: StripeContracts2.Accounts.Request.Create.Capabilities.UpiPayments?
        public var usBankAccountAchPayments: StripeContracts2.Accounts.Request.Create.Capabilities.UsBankAccountAchPayments?
        public var usBankTransferPayments: StripeContracts2.Accounts.Request.Create.Capabilities.UsBankTransferPayments?
        public var vippsPayments: StripeContracts2.Accounts.Request.Create.Capabilities.VippsPayments?
        public var weroPayments: StripeContracts2.Accounts.Request.Create.Capabilities.WeroPayments?
        public var zipPayments: StripeContracts2.Accounts.Request.Create.Capabilities.ZipPayments?

        @inline(never)
        public init(
            acssDebitPayments: StripeContracts2.Accounts.Request.Create.Capabilities.AcssDebitPayments? = nil,
            affirmPayments: StripeContracts2.Accounts.Request.Create.Capabilities.AffirmPayments? = nil,
            afterpayClearpayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.AfterpayClearpayPayments? = nil,
            almaPayments: StripeContracts2.Accounts.Request.Create.Capabilities.AlmaPayments? = nil,
            amazonPayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.AmazonPayPayments? = nil,
            appDistribution: StripeContracts2.Accounts.Request.Create.Capabilities.AppDistribution? = nil,
            auBecsDebitPayments: StripeContracts2.Accounts.Request.Create.Capabilities.AuBecsDebitPayments? = nil,
            bacsDebitPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BacsDebitPayments? = nil,
            bancontactPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BancontactPayments? = nil,
            bankTransferPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BankTransferPayments? = nil,
            billiePayments: StripeContracts2.Accounts.Request.Create.Capabilities.BilliePayments? = nil,
            bizumPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BizumPayments? = nil,
            blikPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BlikPayments? = nil,
            blikRecurringPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BlikRecurringPayments? = nil,
            boletoPayments: StripeContracts2.Accounts.Request.Create.Capabilities.BoletoPayments? = nil,
            cardIssuing: StripeContracts2.Accounts.Request.Create.Capabilities.CardIssuing? = nil,
            cardPayments: StripeContracts2.Accounts.Request.Create.Capabilities.CardPayments? = nil,
            cartesBancairesPayments: StripeContracts2.Accounts.Request.Create.Capabilities.CartesBancairesPayments? = nil,
            cashappPayments: StripeContracts2.Accounts.Request.Create.Capabilities.CashappPayments? = nil,
            cryptoPayments: StripeContracts2.Accounts.Request.Create.Capabilities.CryptoPayments? = nil,
            epsPayments: StripeContracts2.Accounts.Request.Create.Capabilities.EpsPayments? = nil,
            fpxPayments: StripeContracts2.Accounts.Request.Create.Capabilities.FpxPayments? = nil,
            gbBankTransferPayments: StripeContracts2.Accounts.Request.Create.Capabilities.GbBankTransferPayments? = nil,
            giropayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.GiropayPayments? = nil,
            grabpayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.GrabpayPayments? = nil,
            idealPayments: StripeContracts2.Accounts.Request.Create.Capabilities.IdealPayments? = nil,
            indiaInternationalPayments: StripeContracts2.Accounts.Request.Create.Capabilities.IndiaInternationalPayments? = nil,
            jcbPayments: StripeContracts2.Accounts.Request.Create.Capabilities.JcbPayments? = nil,
            jpBankTransferPayments: StripeContracts2.Accounts.Request.Create.Capabilities.JpBankTransferPayments? = nil,
            kakaoPayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.KakaoPayPayments? = nil,
            klarnaPayments: StripeContracts2.Accounts.Request.Create.Capabilities.KlarnaPayments? = nil,
            konbiniPayments: StripeContracts2.Accounts.Request.Create.Capabilities.KonbiniPayments? = nil,
            krCardPayments: StripeContracts2.Accounts.Request.Create.Capabilities.KrCardPayments? = nil,
            legacyPayments: StripeContracts2.Accounts.Request.Create.Capabilities.LegacyPayments? = nil,
            linkPayments: StripeContracts2.Accounts.Request.Create.Capabilities.LinkPayments? = nil,
            mbWayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.MbWayPayments? = nil,
            mobilepayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.MobilepayPayments? = nil,
            multibancoPayments: StripeContracts2.Accounts.Request.Create.Capabilities.MultibancoPayments? = nil,
            mxBankTransferPayments: StripeContracts2.Accounts.Request.Create.Capabilities.MxBankTransferPayments? = nil,
            naverPayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.NaverPayPayments? = nil,
            nzBankAccountBecsDebitPayments: StripeContracts2.Accounts.Request.Create.Capabilities.NzBankAccountBecsDebitPayments? = nil,
            oxxoPayments: StripeContracts2.Accounts.Request.Create.Capabilities.OxxoPayments? = nil,
            p24Payments: StripeContracts2.Accounts.Request.Create.Capabilities.P24Payments? = nil,
            payByBankPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PayByBankPayments? = nil,
            paycoPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PaycoPayments? = nil,
            paynowPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PaynowPayments? = nil,
            paypayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PaypayPayments? = nil,
            paytoPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PaytoPayments? = nil,
            pixPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PixPayments? = nil,
            promptpayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.PromptpayPayments? = nil,
            revolutPayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.RevolutPayPayments? = nil,
            samsungPayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SamsungPayPayments? = nil,
            satispayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SatispayPayments? = nil,
            scalapayPayments: StripeContracts2.Accounts.Request.Create.Capabilities.ScalapayPayments? = nil,
            sepaBankTransferPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SepaBankTransferPayments? = nil,
            sepaDebitPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SepaDebitPayments? = nil,
            sequraPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SequraPayments? = nil,
            sofortPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SofortPayments? = nil,
            sunbitPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SunbitPayments? = nil,
            swishPayments: StripeContracts2.Accounts.Request.Create.Capabilities.SwishPayments? = nil,
            taxReportingUs1099K: StripeContracts2.Accounts.Request.Create.Capabilities.TaxReportingUs1099K? = nil,
            taxReportingUs1099Misc: StripeContracts2.Accounts.Request.Create.Capabilities.TaxReportingUs1099Misc? = nil,
            transfers: StripeContracts2.Accounts.Request.Create.Capabilities.Transfers? = nil,
            treasury: StripeContracts2.Accounts.Request.Create.Capabilities.Treasury? = nil,
            twintPayments: StripeContracts2.Accounts.Request.Create.Capabilities.TwintPayments? = nil,
            upiPayments: StripeContracts2.Accounts.Request.Create.Capabilities.UpiPayments? = nil,
            usBankAccountAchPayments: StripeContracts2.Accounts.Request.Create.Capabilities.UsBankAccountAchPayments? = nil,
            usBankTransferPayments: StripeContracts2.Accounts.Request.Create.Capabilities.UsBankTransferPayments? = nil,
            vippsPayments: StripeContracts2.Accounts.Request.Create.Capabilities.VippsPayments? = nil,
            weroPayments: StripeContracts2.Accounts.Request.Create.Capabilities.WeroPayments? = nil,
            zipPayments: StripeContracts2.Accounts.Request.Create.Capabilities.ZipPayments? = nil
        ) {
            self.acssDebitPayments = acssDebitPayments
            self.affirmPayments = affirmPayments
            self.afterpayClearpayPayments = afterpayClearpayPayments
            self.almaPayments = almaPayments
            self.amazonPayPayments = amazonPayPayments
            self.appDistribution = appDistribution
            self.auBecsDebitPayments = auBecsDebitPayments
            self.bacsDebitPayments = bacsDebitPayments
            self.bancontactPayments = bancontactPayments
            self.bankTransferPayments = bankTransferPayments
            self.billiePayments = billiePayments
            self.bizumPayments = bizumPayments
            self.blikPayments = blikPayments
            self.blikRecurringPayments = blikRecurringPayments
            self.boletoPayments = boletoPayments
            self.cardIssuing = cardIssuing
            self.cardPayments = cardPayments
            self.cartesBancairesPayments = cartesBancairesPayments
            self.cashappPayments = cashappPayments
            self.cryptoPayments = cryptoPayments
            self.epsPayments = epsPayments
            self.fpxPayments = fpxPayments
            self.gbBankTransferPayments = gbBankTransferPayments
            self.giropayPayments = giropayPayments
            self.grabpayPayments = grabpayPayments
            self.idealPayments = idealPayments
            self.indiaInternationalPayments = indiaInternationalPayments
            self.jcbPayments = jcbPayments
            self.jpBankTransferPayments = jpBankTransferPayments
            self.kakaoPayPayments = kakaoPayPayments
            self.klarnaPayments = klarnaPayments
            self.konbiniPayments = konbiniPayments
            self.krCardPayments = krCardPayments
            self.legacyPayments = legacyPayments
            self.linkPayments = linkPayments
            self.mbWayPayments = mbWayPayments
            self.mobilepayPayments = mobilepayPayments
            self.multibancoPayments = multibancoPayments
            self.mxBankTransferPayments = mxBankTransferPayments
            self.naverPayPayments = naverPayPayments
            self.nzBankAccountBecsDebitPayments = nzBankAccountBecsDebitPayments
            self.oxxoPayments = oxxoPayments
            self.p24Payments = p24Payments
            self.payByBankPayments = payByBankPayments
            self.paycoPayments = paycoPayments
            self.paynowPayments = paynowPayments
            self.paypayPayments = paypayPayments
            self.paytoPayments = paytoPayments
            self.pixPayments = pixPayments
            self.promptpayPayments = promptpayPayments
            self.revolutPayPayments = revolutPayPayments
            self.samsungPayPayments = samsungPayPayments
            self.satispayPayments = satispayPayments
            self.scalapayPayments = scalapayPayments
            self.sepaBankTransferPayments = sepaBankTransferPayments
            self.sepaDebitPayments = sepaDebitPayments
            self.sequraPayments = sequraPayments
            self.sofortPayments = sofortPayments
            self.sunbitPayments = sunbitPayments
            self.swishPayments = swishPayments
            self.taxReportingUs1099K = taxReportingUs1099K
            self.taxReportingUs1099Misc = taxReportingUs1099Misc
            self.transfers = transfers
            self.treasury = treasury
            self.twintPayments = twintPayments
            self.upiPayments = upiPayments
            self.usBankAccountAchPayments = usBankAccountAchPayments
            self.usBankTransferPayments = usBankTransferPayments
            self.vippsPayments = vippsPayments
            self.weroPayments = weroPayments
            self.zipPayments = zipPayments
        }
    }
}

extension StripeContracts2.Accounts.Request.Create {
    @Form(keys: .snake)
    public struct Company: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts2.Accounts.Request.Create.Company.Address?
        public var addressKana: StripeContracts2.Accounts.Request.Create.Company.AddressKana?
        public var addressKanji: StripeContracts2.Accounts.Request.Create.Company.AddressKanji?
        public var administrativeAddress: StripeContracts2.Accounts.Request.Create.Company.AdministrativeAddress?
        public var directorsProvided: Bool?
        public var directorshipDeclaration: StripeContracts2.Accounts.Request.Create.Company.DirectorshipDeclaration?
        public var executivesProvided: Bool?
        public var exportLicenseId: String?
        public var exportPurposeCode: String?
        public var name: String?
        public var nameKana: String?
        public var nameKanji: String?
        public var ownersProvided: Bool?
        public var ownershipDeclaration: StripeContracts2.Accounts.Request.Create.Company.OwnershipDeclaration?
        public var ownershipExemptionReason: Stripe.Change<StripeContracts2.Accounts.Request.Create.Company.OwnershipExemptionReason>?
        public var phone: String?
        public var physicalAddress: StripeContracts2.Accounts.Request.Create.Company.PhysicalAddress?
        public var principalPlaceOfBusiness: StripeContracts2.Accounts.Request.Create.Company.PrincipalPlaceOfBusiness?
        public var registrationDate: Stripe.Change<StripeContracts2.Accounts.Request.Create.Company.RegistrationDate>?
        public var registrationNumber: String?
        public var representativeDeclaration: StripeContracts2.Accounts.Request.Create.Company.RepresentativeDeclaration?
        public var structure: Stripe.Change<StripeContracts2.Accounts.Request.Create.Company.Structure>?
        public var taxId: String?
        public var taxIdRegistrar: String?
        public var vatId: String?
        public var verification: StripeContracts2.Accounts.Request.Create.Company.Verification?

        @inline(never)
        public init(
            address: StripeContracts2.Accounts.Request.Create.Company.Address? = nil,
            addressKana: StripeContracts2.Accounts.Request.Create.Company.AddressKana? = nil,
            addressKanji: StripeContracts2.Accounts.Request.Create.Company.AddressKanji? = nil,
            administrativeAddress: StripeContracts2.Accounts.Request.Create.Company.AdministrativeAddress? = nil,
            directorsProvided: Bool? = nil,
            directorshipDeclaration: StripeContracts2.Accounts.Request.Create.Company.DirectorshipDeclaration? = nil,
            executivesProvided: Bool? = nil,
            exportLicenseId: String? = nil,
            exportPurposeCode: String? = nil,
            name: String? = nil,
            nameKana: String? = nil,
            nameKanji: String? = nil,
            ownersProvided: Bool? = nil,
            ownershipDeclaration: StripeContracts2.Accounts.Request.Create.Company.OwnershipDeclaration? = nil,
            ownershipExemptionReason: Stripe.Change<StripeContracts2.Accounts.Request.Create.Company.OwnershipExemptionReason>? = nil,
            phone: String? = nil,
            physicalAddress: StripeContracts2.Accounts.Request.Create.Company.PhysicalAddress? = nil,
            principalPlaceOfBusiness: StripeContracts2.Accounts.Request.Create.Company.PrincipalPlaceOfBusiness? = nil,
            registrationDate: Stripe.Change<StripeContracts2.Accounts.Request.Create.Company.RegistrationDate>? = nil,
            registrationNumber: String? = nil,
            representativeDeclaration: StripeContracts2.Accounts.Request.Create.Company.RepresentativeDeclaration? = nil,
            structure: Stripe.Change<StripeContracts2.Accounts.Request.Create.Company.Structure>? = nil,
            taxId: String? = nil,
            taxIdRegistrar: String? = nil,
            vatId: String? = nil,
            verification: StripeContracts2.Accounts.Request.Create.Company.Verification? = nil
        ) {
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.administrativeAddress = administrativeAddress
            self.directorsProvided = directorsProvided
            self.directorshipDeclaration = directorshipDeclaration
            self.executivesProvided = executivesProvided
            self.exportLicenseId = exportLicenseId
            self.exportPurposeCode = exportPurposeCode
            self.name = name
            self.nameKana = nameKana
            self.nameKanji = nameKanji
            self.ownersProvided = ownersProvided
            self.ownershipDeclaration = ownershipDeclaration
            self.ownershipExemptionReason = ownershipExemptionReason
            self.phone = phone
            self.physicalAddress = physicalAddress
            self.principalPlaceOfBusiness = principalPlaceOfBusiness
            self.registrationDate = registrationDate
            self.registrationNumber = registrationNumber
            self.representativeDeclaration = representativeDeclaration
            self.structure = structure
            self.taxId = taxId
            self.taxIdRegistrar = taxIdRegistrar
            self.vatId = vatId
            self.verification = verification
        }
    }
}

extension StripeContracts2.Accounts.Request.Create {
    @Form(keys: .snake)
    public struct Controller: Hashable, Sendable, Form.Coded {
        public var fees: StripeContracts2.Accounts.Request.Create.Controller.Fees?
        public var losses: StripeContracts2.Accounts.Request.Create.Controller.Losses?
        public var requirementCollection: StripeContracts2.Accounts.Request.Create.Controller.RequirementCollection?
        public var stripeDashboard: StripeContracts2.Accounts.Request.Create.Controller.StripeDashboard?

        public init(
            fees: StripeContracts2.Accounts.Request.Create.Controller.Fees? = nil,
            losses: StripeContracts2.Accounts.Request.Create.Controller.Losses? = nil,
            requirementCollection: StripeContracts2.Accounts.Request.Create.Controller.RequirementCollection? = nil,
            stripeDashboard: StripeContracts2.Accounts.Request.Create.Controller.StripeDashboard? = nil
        ) {
            self.fees = fees
            self.losses = losses
            self.requirementCollection = requirementCollection
            self.stripeDashboard = stripeDashboard
        }
    }
}

extension StripeContracts2.Accounts.Request.Create {
    @Form(keys: .snake)
    public struct Documents: Hashable, Sendable, Form.Coded {
        public var bankAccountOwnershipVerification: StripeContracts2.Accounts.Request.Create.Documents.BankAccountOwnershipVerification?
        public var companyLicense: StripeContracts2.Accounts.Request.Create.Documents.CompanyLicense?
        public var companyMemorandumOfAssociation: StripeContracts2.Accounts.Request.Create.Documents.CompanyMemorandumOfAssociation?
        public var companyMinisterialDecree: StripeContracts2.Accounts.Request.Create.Documents.CompanyMinisterialDecree?
        public var companyRegistrationVerification: StripeContracts2.Accounts.Request.Create.Documents.CompanyRegistrationVerification?
        public var companyTaxIdVerification: StripeContracts2.Accounts.Request.Create.Documents.CompanyTaxIdVerification?
        public var proofOfAddress: StripeContracts2.Accounts.Request.Create.Documents.ProofOfAddress?
        public var proofOfBusinessPresence: StripeContracts2.Accounts.Request.Create.Documents.ProofOfBusinessPresence?
        public var proofOfRegistration: StripeContracts2.Accounts.Request.Create.Documents.ProofOfRegistration?
        public var proofOfUltimateBeneficialOwnership: StripeContracts2.Accounts.Request.Create.Documents.ProofOfUltimateBeneficialOwnership?

        public init(
            bankAccountOwnershipVerification: StripeContracts2.Accounts.Request.Create.Documents.BankAccountOwnershipVerification? = nil,
            companyLicense: StripeContracts2.Accounts.Request.Create.Documents.CompanyLicense? = nil,
            companyMemorandumOfAssociation: StripeContracts2.Accounts.Request.Create.Documents.CompanyMemorandumOfAssociation? = nil,
            companyMinisterialDecree: StripeContracts2.Accounts.Request.Create.Documents.CompanyMinisterialDecree? = nil,
            companyRegistrationVerification: StripeContracts2.Accounts.Request.Create.Documents.CompanyRegistrationVerification? = nil,
            companyTaxIdVerification: StripeContracts2.Accounts.Request.Create.Documents.CompanyTaxIdVerification? = nil,
            proofOfAddress: StripeContracts2.Accounts.Request.Create.Documents.ProofOfAddress? = nil,
            proofOfBusinessPresence: StripeContracts2.Accounts.Request.Create.Documents.ProofOfBusinessPresence? = nil,
            proofOfRegistration: StripeContracts2.Accounts.Request.Create.Documents.ProofOfRegistration? = nil,
            proofOfUltimateBeneficialOwnership: StripeContracts2.Accounts.Request.Create.Documents.ProofOfUltimateBeneficialOwnership? = nil
        ) {
            self.bankAccountOwnershipVerification = bankAccountOwnershipVerification
            self.companyLicense = companyLicense
            self.companyMemorandumOfAssociation = companyMemorandumOfAssociation
            self.companyMinisterialDecree = companyMinisterialDecree
            self.companyRegistrationVerification = companyRegistrationVerification
            self.companyTaxIdVerification = companyTaxIdVerification
            self.proofOfAddress = proofOfAddress
            self.proofOfBusinessPresence = proofOfBusinessPresence
            self.proofOfRegistration = proofOfRegistration
            self.proofOfUltimateBeneficialOwnership = proofOfUltimateBeneficialOwnership
        }
    }
}

extension StripeContracts2.Accounts.Request.Create {
    @Form(keys: .snake)
    public struct Groups: Hashable, Sendable, Form.Coded {
        public var paymentsPricing: Stripe.Change<String>?

        public init(paymentsPricing: Stripe.Change<String>? = nil) {
            self.paymentsPricing = paymentsPricing
        }
    }
}

extension StripeContracts2.Accounts.Request.Create {
    @Form(keys: .snake)
    public struct Individual: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts2.Accounts.Request.Create.Individual.Address?
        public var addressKana: StripeContracts2.Accounts.Request.Create.Individual.AddressKana?
        public var addressKanji: StripeContracts2.Accounts.Request.Create.Individual.AddressKanji?
        public var dob: Stripe.Change<StripeContracts2.Accounts.Request.Create.Individual.Dob>?
        public var email: String?
        public var firstName: String?
        public var firstNameKana: String?
        public var firstNameKanji: String?
        public var fullNameAliases: Stripe.Change<[String]>?
        public var gender: String?
        public var idNumber: String?
        public var idNumberSecondary: String?
        public var lastName: String?
        public var lastNameKana: String?
        public var lastNameKanji: String?
        public var maidenName: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var phone: String?
        public var politicalExposure: StripeContracts2.Accounts.Request.Create.Individual.PoliticalExposure?
        public var registeredAddress: StripeContracts2.Accounts.Request.Create.Individual.RegisteredAddress?
        public var relationship: StripeContracts2.Accounts.Request.Create.Individual.Relationship?
        @Named("ssn_last_4")
        public var ssnLast4: String?
        public var verification: StripeContracts2.Accounts.Request.Create.Individual.Verification?

        @inline(never)
        public init(
            address: StripeContracts2.Accounts.Request.Create.Individual.Address? = nil,
            addressKana: StripeContracts2.Accounts.Request.Create.Individual.AddressKana? = nil,
            addressKanji: StripeContracts2.Accounts.Request.Create.Individual.AddressKanji? = nil,
            dob: Stripe.Change<StripeContracts2.Accounts.Request.Create.Individual.Dob>? = nil,
            email: String? = nil,
            firstName: String? = nil,
            firstNameKana: String? = nil,
            firstNameKanji: String? = nil,
            fullNameAliases: Stripe.Change<[String]>? = nil,
            gender: String? = nil,
            idNumber: String? = nil,
            idNumberSecondary: String? = nil,
            lastName: String? = nil,
            lastNameKana: String? = nil,
            lastNameKanji: String? = nil,
            maidenName: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            phone: String? = nil,
            politicalExposure: StripeContracts2.Accounts.Request.Create.Individual.PoliticalExposure? = nil,
            registeredAddress: StripeContracts2.Accounts.Request.Create.Individual.RegisteredAddress? = nil,
            relationship: StripeContracts2.Accounts.Request.Create.Individual.Relationship? = nil,
            ssnLast4: String? = nil,
            verification: StripeContracts2.Accounts.Request.Create.Individual.Verification? = nil
        ) {
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.dob = dob
            self.email = email
            self.firstName = firstName
            self.firstNameKana = firstNameKana
            self.firstNameKanji = firstNameKanji
            self.fullNameAliases = fullNameAliases
            self.gender = gender
            self.idNumber = idNumber
            self.idNumberSecondary = idNumberSecondary
            self.lastName = lastName
            self.lastNameKana = lastNameKana
            self.lastNameKanji = lastNameKanji
            self.maidenName = maidenName
            self.metadata = metadata
            self.phone = phone
            self.politicalExposure = politicalExposure
            self.registeredAddress = registeredAddress
            self.relationship = relationship
            self.ssnLast4 = ssnLast4
            self.verification = verification
        }
    }
}

extension StripeContracts2.Accounts.Request.Create {
    @Form(keys: .snake)
    public struct Settings: Hashable, Sendable, Form.Coded {
        public var bacsDebitPayments: StripeContracts2.Accounts.Request.Create.Settings.BacsDebitPayments?
        public var branding: StripeContracts2.Accounts.Request.Create.Settings.Branding?
        public var cardIssuing: StripeContracts2.Accounts.Request.Create.Settings.CardIssuing?
        public var cardPayments: StripeContracts2.Accounts.Request.Create.Settings.CardPayments?
        public var invoices: StripeContracts2.Accounts.Request.Create.Settings.Invoices?
        public var payments: StripeContracts2.Accounts.Request.Create.Settings.Payments?
        public var payouts: StripeContracts2.Accounts.Request.Create.Settings.Payouts?
        public var paypayPayments: StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments?
        public var sepaDebitPayments: StripeContracts2.Accounts.Request.Create.Settings.SepaDebitPayments?
        public var treasury: StripeContracts2.Accounts.Request.Create.Settings.Treasury?

        public init(
            bacsDebitPayments: StripeContracts2.Accounts.Request.Create.Settings.BacsDebitPayments? = nil,
            branding: StripeContracts2.Accounts.Request.Create.Settings.Branding? = nil,
            cardIssuing: StripeContracts2.Accounts.Request.Create.Settings.CardIssuing? = nil,
            cardPayments: StripeContracts2.Accounts.Request.Create.Settings.CardPayments? = nil,
            invoices: StripeContracts2.Accounts.Request.Create.Settings.Invoices? = nil,
            payments: StripeContracts2.Accounts.Request.Create.Settings.Payments? = nil,
            payouts: StripeContracts2.Accounts.Request.Create.Settings.Payouts? = nil,
            paypayPayments: StripeContracts2.Accounts.Request.Create.Settings.PaypayPayments? = nil,
            sepaDebitPayments: StripeContracts2.Accounts.Request.Create.Settings.SepaDebitPayments? = nil,
            treasury: StripeContracts2.Accounts.Request.Create.Settings.Treasury? = nil
        ) {
            self.bacsDebitPayments = bacsDebitPayments
            self.branding = branding
            self.cardIssuing = cardIssuing
            self.cardPayments = cardPayments
            self.invoices = invoices
            self.payments = payments
            self.payouts = payouts
            self.paypayPayments = paypayPayments
            self.sepaDebitPayments = sepaDebitPayments
            self.treasury = treasury
        }
    }
}

extension StripeContracts2.Accounts.Request.Create {
    @Form(keys: .snake)
    public struct TosAcceptance: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var serviceAgreement: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, serviceAgreement: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.serviceAgreement = serviceAgreement
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts2.Accounts.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case custom
        case express
        case standard
    }
}

extension StripeContracts2.Accounts.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Accounts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.BusinessProfile.MinorityOwnedBusinessDesignation {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Update.BusinessProfile {
    @Form(keys: .snake)
    public struct AnnualRevenue: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var fiscalYearEnd: String

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>, fiscalYearEnd: String) {
            self.amount = amount
            self.currency = currency
            self.fiscalYearEnd = fiscalYearEnd
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.BusinessProfile {
    public enum MinorityOwnedBusinessDesignation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lgbtqiOwnedBusiness = "lgbtqi_owned_business"
        case minorityOwnedBusiness = "minority_owned_business"
        case noneOfTheseApply = "none_of_these_apply"
        case preferNotToAnswer = "prefer_not_to_answer"
        case womenOwnedBusiness = "women_owned_business"
    }
}

extension StripeContracts2.Accounts.Request.Update.BusinessProfile {
    @Form(keys: .snake)
    public struct MonthlyEstimatedRevenue: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>

        public init(amount: Int64, currency: Coder::Coder.Text<ISO.`4217`.Code>) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.BusinessProfile {
    @Form(keys: .snake)
    public struct SupportAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.BusinessType {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct AcssDebitPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct AffirmPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct AfterpayClearpayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct AlmaPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct AmazonPayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct AppDistribution: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct AuBecsDebitPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct BacsDebitPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct BancontactPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct BankTransferPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct BilliePayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct BizumPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct BlikPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct BlikRecurringPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct BoletoPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct CardIssuing: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct CardPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct CartesBancairesPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct CashappPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct CryptoPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct EpsPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct FpxPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct GbBankTransferPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct GiropayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct GrabpayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct IdealPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct IndiaInternationalPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct JcbPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct JpBankTransferPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct KakaoPayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct KlarnaPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct KonbiniPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct KrCardPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct LegacyPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct LinkPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct MbWayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct MobilepayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct MultibancoPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct MxBankTransferPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct NaverPayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct NzBankAccountBecsDebitPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct OxxoPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct P24Payments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct PayByBankPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct PaycoPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct PaynowPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct PaypayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct PaytoPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct PixPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct PromptpayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct RevolutPayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct SamsungPayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct SatispayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct ScalapayPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct SepaBankTransferPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct SepaDebitPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct SequraPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct SofortPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct SunbitPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct SwishPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct TaxReportingUs1099K: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct TaxReportingUs1099Misc: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct Transfers: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct Treasury: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct TwintPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct UpiPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct UsBankAccountAchPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct UsBankTransferPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct VippsPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct WeroPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Capabilities {
    @Form(keys: .snake)
    public struct ZipPayments: Hashable, Sendable, Form.Coded {
        public var requested: Bool?

        public init(requested: Bool? = nil) {
            self.requested = requested
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Company.OwnershipExemptionReason {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Update.Company.Structure {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Update.Company.Verification {
    @Form(keys: .snake)
    public struct Document: Hashable, Sendable, Form.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Company {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Company {
    @Form(keys: .snake)
    public struct AddressKana: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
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

extension StripeContracts2.Accounts.Request.Update.Company {
    @Form(keys: .snake)
    public struct AddressKanji: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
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

extension StripeContracts2.Accounts.Request.Update.Company {
    @Form(keys: .snake)
    public struct AdministrativeAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Company {
    @Form(keys: .snake)
    public struct DirectorshipDeclaration: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Company {
    @Form(keys: .snake)
    public struct OwnershipDeclaration: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Company {
    public enum OwnershipExemptionReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case qualifiedEntityExceedsOwnershipThreshold = "qualified_entity_exceeds_ownership_threshold"
        case qualifiesAsFinancialInstitution = "qualifies_as_financial_institution"
    }
}

extension StripeContracts2.Accounts.Request.Update.Company {
    @Form(keys: .snake)
    public struct PhysicalAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Company {
    @Form(keys: .snake)
    public struct PrincipalPlaceOfBusiness: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Company {
    @Form(keys: .snake)
    public struct RegistrationDate: Hashable, Sendable, Form.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Company {
    @Form(keys: .snake)
    public struct RepresentativeDeclaration: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Company {
    public enum Structure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case freeZoneEstablishment = "free_zone_establishment"
        case freeZoneLlc = "free_zone_llc"
        case governmentInstrumentality = "government_instrumentality"
        case governmentalUnit = "governmental_unit"
        case incorporatedNonProfit = "incorporated_non_profit"
        case incorporatedPartnership = "incorporated_partnership"
        case limitedLiabilityPartnership = "limited_liability_partnership"
        case llc
        case multiMemberLlc = "multi_member_llc"
        case privateCompany = "private_company"
        case privateCorporation = "private_corporation"
        case privatePartnership = "private_partnership"
        case publicCompany = "public_company"
        case publicCorporation = "public_corporation"
        case publicPartnership = "public_partnership"
        case registeredCharity = "registered_charity"
        case singleMemberLlc = "single_member_llc"
        case soleEstablishment = "sole_establishment"
        case soleProprietorship = "sole_proprietorship"
        case taxExemptGovernmentInstrumentality = "tax_exempt_government_instrumentality"
        case unincorporatedAssociation = "unincorporated_association"
        case unincorporatedNonProfit = "unincorporated_non_profit"
        case unincorporatedPartnership = "unincorporated_partnership"
    }
}

extension StripeContracts2.Accounts.Request.Update.Company {
    @Form(keys: .snake)
    public struct Verification: Hashable, Sendable, Form.Coded {
        public var document: StripeContracts2.Accounts.Request.Update.Company.Verification.Document?

        public init(document: StripeContracts2.Accounts.Request.Update.Company.Verification.Document? = nil) {
            self.document = document
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Documents.ProofOfRegistration {
    @Form(keys: .snake)
    public struct Signer: Hashable, Sendable, Form.Coded {
        public var person: String?

        public init(person: String? = nil) {
            self.person = person
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Documents.ProofOfUltimateBeneficialOwnership {
    @Form(keys: .snake)
    public struct Signer: Hashable, Sendable, Form.Coded {
        public var person: String?

        public init(person: String? = nil) {
            self.person = person
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Documents {
    @Form(keys: .snake)
    public struct BankAccountOwnershipVerification: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Documents {
    @Form(keys: .snake)
    public struct CompanyLicense: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Documents {
    @Form(keys: .snake)
    public struct CompanyMemorandumOfAssociation: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Documents {
    @Form(keys: .snake)
    public struct CompanyMinisterialDecree: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Documents {
    @Form(keys: .snake)
    public struct CompanyRegistrationVerification: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Documents {
    @Form(keys: .snake)
    public struct CompanyTaxIdVerification: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Documents {
    @Form(keys: .snake)
    public struct ProofOfAddress: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Documents {
    @Form(keys: .snake)
    public struct ProofOfBusinessPresence: Hashable, Sendable, Form.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Documents {
    @Form(keys: .snake)
    public struct ProofOfRegistration: Hashable, Sendable, Form.Coded {
        public var files: [String]?
        public var signer: StripeContracts2.Accounts.Request.Update.Documents.ProofOfRegistration.Signer?

        public init(files: [String]? = nil, signer: StripeContracts2.Accounts.Request.Update.Documents.ProofOfRegistration.Signer? = nil) {
            self.files = files
            self.signer = signer
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Documents {
    @Form(keys: .snake)
    public struct ProofOfUltimateBeneficialOwnership: Hashable, Sendable, Form.Coded {
        public var files: [String]?
        public var signer: StripeContracts2.Accounts.Request.Update.Documents.ProofOfUltimateBeneficialOwnership.Signer?

        public init(files: [String]? = nil, signer: StripeContracts2.Accounts.Request.Update.Documents.ProofOfUltimateBeneficialOwnership.Signer? = nil) {
            self.files = files
            self.signer = signer
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Individual.PoliticalExposure {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Update.Individual.Verification {
    @Form(keys: .snake)
    public struct AdditionalDocument: Hashable, Sendable, Form.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Individual.Verification {
    @Form(keys: .snake)
    public struct Document: Hashable, Sendable, Form.Coded {
        public var back: String?
        public var front: String?

        public init(back: String? = nil, front: String? = nil) {
            self.back = back
            self.front = front
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Individual {
    @Form(keys: .snake)
    public struct Address: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Individual {
    @Form(keys: .snake)
    public struct AddressKana: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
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

extension StripeContracts2.Accounts.Request.Update.Individual {
    @Form(keys: .snake)
    public struct AddressKanji: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?
        public var town: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil, town: String? = nil) {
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

extension StripeContracts2.Accounts.Request.Update.Individual {
    @Form(keys: .snake)
    public struct Dob: Hashable, Sendable, Form.Coded {
        public var day: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, month: Int64, year: Int64) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Individual {
    public enum PoliticalExposure: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case existing
        case none
    }
}

extension StripeContracts2.Accounts.Request.Update.Individual {
    @Form(keys: .snake)
    public struct RegisteredAddress: Hashable, Sendable, Form.Coded {
        public var city: String?
        public var country: String?
        public var line1: String?
        public var line2: String?
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.state = state
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Individual {
    @Form(keys: .snake)
    public struct Relationship: Hashable, Sendable, Form.Coded {
        public var director: Bool?
        public var executive: Bool?
        public var owner: Bool?
        public var percentOwnership: Stripe.Change<Double>?
        public var title: String?

        public init(director: Bool? = nil, executive: Bool? = nil, owner: Bool? = nil, percentOwnership: Stripe.Change<Double>? = nil, title: String? = nil) {
            self.director = director
            self.executive = executive
            self.owner = owner
            self.percentOwnership = percentOwnership
            self.title = title
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Individual {
    @Form(keys: .snake)
    public struct Verification: Hashable, Sendable, Form.Coded {
        public var additionalDocument: StripeContracts2.Accounts.Request.Update.Individual.Verification.AdditionalDocument?
        public var document: StripeContracts2.Accounts.Request.Update.Individual.Verification.Document?

        public init(
            additionalDocument: StripeContracts2.Accounts.Request.Update.Individual.Verification.AdditionalDocument? = nil,
            document: StripeContracts2.Accounts.Request.Update.Individual.Verification.Document? = nil
        ) {
            self.additionalDocument = additionalDocument
            self.document = document
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.CardIssuing {
    @Form(keys: .snake)
    public struct TosAcceptance: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: Stripe.Change<String>?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: Stripe.Change<String>? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.CardPayments {
    @Form(keys: .snake)
    public struct DeclineOn: Hashable, Sendable, Form.Coded {
        public var avsFailure: Bool?
        public var cvcFailure: Bool?

        public init(avsFailure: Bool? = nil, cvcFailure: Bool? = nil) {
            self.avsFailure = avsFailure
            self.cvcFailure = cvcFailure
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.Invoices.HostedPaymentMethodSave {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Update.Settings.Invoices {
    public enum HostedPaymentMethodSave: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case never
        case offer
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule.DelayDays {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(String.fields, node) { return .minimum(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .minimum(let value): try String.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule.Interval {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule.WeeklyAnchor {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule.WeeklyPayoutDays {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule {
    public indirect enum DelayDays: Hashable, Sendable, Form.Coded {
        case minimum(String)
        case integer(Int64)
        case other(String)
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule {
    public enum Interval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case daily
        case manual
        case monthly
        case weekly
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule {
    public enum WeeklyAnchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case friday
        case monday
        case saturday
        case sunday
        case thursday
        case tuesday
        case wednesday
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule {
    public enum WeeklyPayoutDays: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case friday
        case monday
        case thursday
        case tuesday
        case wednesday
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.Payouts {
    @Form(keys: .snake)
    public struct Schedule: Hashable, Sendable, Form.Coded {
        public var delayDays: StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule.DelayDays?
        public var interval: StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule.Interval?
        public var monthlyAnchor: Int64?
        public var monthlyPayoutDays: [Int64]?
        public var weeklyAnchor: StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule.WeeklyAnchor?
        public var weeklyPayoutDays: [StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule.WeeklyPayoutDays]?

        public init(
            delayDays: StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule.DelayDays? = nil,
            interval: StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule.Interval? = nil,
            monthlyAnchor: Int64? = nil,
            monthlyPayoutDays: [Int64]? = nil,
            weeklyAnchor: StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule.WeeklyAnchor? = nil,
            weeklyPayoutDays: [StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule.WeeklyPayoutDays]? = nil
        ) {
            self.delayDays = delayDays
            self.interval = interval
            self.monthlyAnchor = monthlyAnchor
            self.monthlyPayoutDays = monthlyPayoutDays
            self.weeklyAnchor = weeklyAnchor
            self.weeklyPayoutDays = weeklyPayoutDays
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.GoodsType {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.Site.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.Site {
    @Form(keys: .snake)
    public struct InDevelopment: Hashable, Sendable, Form.Coded {
        public var password: String
        public var username: String?

        public init(password: String, username: String? = nil) {
            self.password = password
            self.username = username
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.Site {
    @Form(keys: .snake)
    public struct Restricted: Hashable, Sendable, Form.Coded {
        public var paymentFlowFile: String?

        public init(paymentFlowFile: String? = nil) {
            self.paymentFlowFile = paymentFlowFile
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.Site {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessible
        case inDevelopment = "in_development"
        case restricted
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments {
    public enum GoodsType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case digitalContent = "digital_content"
        case other
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments {
    @Form(keys: .snake)
    public struct Site: Hashable, Sendable, Form.Coded {
        public var accessible: [String: String]?
        public var inDevelopment: StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.Site.InDevelopment?
        public var restricted: StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.Site.Restricted?
        public var type: StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.Site.TypeValue?

        public init(
            accessible: [String: String]? = nil,
            inDevelopment: StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.Site.InDevelopment? = nil,
            restricted: StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.Site.Restricted? = nil,
            type: StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.Site.TypeValue? = nil
        ) {
            self.accessible = accessible
            self.inDevelopment = inDevelopment
            self.restricted = restricted
            self.type = type
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings.Treasury {
    @Form(keys: .snake)
    public struct TosAcceptance: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var userAgent: Stripe.Change<String>?

        public init(date: Int64? = nil, ip: String? = nil, userAgent: Stripe.Change<String>? = nil) {
            self.date = date
            self.ip = ip
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings {
    @Form(keys: .snake)
    public struct BacsDebitPayments: Hashable, Sendable, Form.Coded {
        public var displayName: String?

        public init(displayName: String? = nil) {
            self.displayName = displayName
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings {
    @Form(keys: .snake)
    public struct Branding: Hashable, Sendable, Form.Coded {
        public var icon: String?
        public var logo: String?
        public var primaryColor: String?
        public var secondaryColor: String?

        public init(icon: String? = nil, logo: String? = nil, primaryColor: String? = nil, secondaryColor: String? = nil) {
            self.icon = icon
            self.logo = logo
            self.primaryColor = primaryColor
            self.secondaryColor = secondaryColor
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings {
    @Form(keys: .snake)
    public struct CardIssuing: Hashable, Sendable, Form.Coded {
        public var tosAcceptance: StripeContracts2.Accounts.Request.Update.Settings.CardIssuing.TosAcceptance?

        public init(tosAcceptance: StripeContracts2.Accounts.Request.Update.Settings.CardIssuing.TosAcceptance? = nil) {
            self.tosAcceptance = tosAcceptance
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings {
    @Form(keys: .snake)
    public struct CardPayments: Hashable, Sendable, Form.Coded {
        public var declineOn: StripeContracts2.Accounts.Request.Update.Settings.CardPayments.DeclineOn?
        public var statementDescriptorPrefix: String?
        public var statementDescriptorPrefixKana: Stripe.Change<String>?
        public var statementDescriptorPrefixKanji: Stripe.Change<String>?

        public init(
            declineOn: StripeContracts2.Accounts.Request.Update.Settings.CardPayments.DeclineOn? = nil,
            statementDescriptorPrefix: String? = nil,
            statementDescriptorPrefixKana: Stripe.Change<String>? = nil,
            statementDescriptorPrefixKanji: Stripe.Change<String>? = nil
        ) {
            self.declineOn = declineOn
            self.statementDescriptorPrefix = statementDescriptorPrefix
            self.statementDescriptorPrefixKana = statementDescriptorPrefixKana
            self.statementDescriptorPrefixKanji = statementDescriptorPrefixKanji
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings {
    @Form(keys: .snake)
    public struct Invoices: Hashable, Sendable, Form.Coded {
        public var defaultAccountTaxIds: Stripe.Change<[String]>?
        public var hostedPaymentMethodSave: StripeContracts2.Accounts.Request.Update.Settings.Invoices.HostedPaymentMethodSave?

        public init(defaultAccountTaxIds: Stripe.Change<[String]>? = nil, hostedPaymentMethodSave: StripeContracts2.Accounts.Request.Update.Settings.Invoices.HostedPaymentMethodSave? = nil) {
            self.defaultAccountTaxIds = defaultAccountTaxIds
            self.hostedPaymentMethodSave = hostedPaymentMethodSave
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings {
    @Form(keys: .snake)
    public struct Payments: Hashable, Sendable, Form.Coded {
        public var statementDescriptor: String?
        public var statementDescriptorKana: String?
        public var statementDescriptorKanji: String?

        public init(statementDescriptor: String? = nil, statementDescriptorKana: String? = nil, statementDescriptorKanji: String? = nil) {
            self.statementDescriptor = statementDescriptor
            self.statementDescriptorKana = statementDescriptorKana
            self.statementDescriptorKanji = statementDescriptorKanji
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings {
    @Form(keys: .snake)
    public struct Payouts: Hashable, Sendable, Form.Coded {
        public var debitNegativeBalances: Bool?
        public var schedule: StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule?
        public var statementDescriptor: String?

        public init(debitNegativeBalances: Bool? = nil, schedule: StripeContracts2.Accounts.Request.Update.Settings.Payouts.Schedule? = nil, statementDescriptor: String? = nil) {
            self.debitNegativeBalances = debitNegativeBalances
            self.schedule = schedule
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings {
    @Form(keys: .snake)
    public struct PaypayPayments: Hashable, Sendable, Form.Coded {
        public var additionalFiles: [String]?
        public var goodsType: StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.GoodsType?
        public var site: StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.Site?

        public init(
            additionalFiles: [String]? = nil,
            goodsType: StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.GoodsType? = nil,
            site: StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments.Site? = nil
        ) {
            self.additionalFiles = additionalFiles
            self.goodsType = goodsType
            self.site = site
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings {
    @Form(keys: .snake)
    public struct SepaDebitPayments: Hashable, Sendable, Form.Coded {
        public var creditorId: String?

        public init(creditorId: String? = nil) {
            self.creditorId = creditorId
        }
    }
}

extension StripeContracts2.Accounts.Request.Update.Settings {
    @Form(keys: .snake)
    public struct Treasury: Hashable, Sendable, Form.Coded {
        public var tosAcceptance: StripeContracts2.Accounts.Request.Update.Settings.Treasury.TosAcceptance?

        public init(tosAcceptance: StripeContracts2.Accounts.Request.Update.Settings.Treasury.TosAcceptance? = nil) {
            self.tosAcceptance = tosAcceptance
        }
    }
}

extension StripeContracts2.Accounts.Request.Update {
    @Form(keys: .snake)
    public struct BusinessProfile: Hashable, Sendable, Form.Coded {
        public var annualRevenue: StripeContracts2.Accounts.Request.Update.BusinessProfile.AnnualRevenue?
        public var estimatedWorkerCount: Int64?
        public var mcc: String?
        public var minorityOwnedBusinessDesignation: [StripeContracts2.Accounts.Request.Update.BusinessProfile.MinorityOwnedBusinessDesignation]?
        public var monthlyEstimatedRevenue: StripeContracts2.Accounts.Request.Update.BusinessProfile.MonthlyEstimatedRevenue?
        public var name: String?
        public var productDescription: String?
        public var specifiedCommercialTransactionsActUrl: Stripe.Change<String>?
        public var supportAddress: StripeContracts2.Accounts.Request.Update.BusinessProfile.SupportAddress?
        public var supportEmail: String?
        public var supportPhone: String?
        public var supportUrl: Stripe.Change<String>?
        public var url: String?

        public init(
            annualRevenue: StripeContracts2.Accounts.Request.Update.BusinessProfile.AnnualRevenue? = nil,
            estimatedWorkerCount: Int64? = nil,
            mcc: String? = nil,
            minorityOwnedBusinessDesignation: [StripeContracts2.Accounts.Request.Update.BusinessProfile.MinorityOwnedBusinessDesignation]? = nil,
            monthlyEstimatedRevenue: StripeContracts2.Accounts.Request.Update.BusinessProfile.MonthlyEstimatedRevenue? = nil,
            name: String? = nil,
            productDescription: String? = nil,
            specifiedCommercialTransactionsActUrl: Stripe.Change<String>? = nil,
            supportAddress: StripeContracts2.Accounts.Request.Update.BusinessProfile.SupportAddress? = nil,
            supportEmail: String? = nil,
            supportPhone: String? = nil,
            supportUrl: Stripe.Change<String>? = nil,
            url: String? = nil
        ) {
            self.annualRevenue = annualRevenue
            self.estimatedWorkerCount = estimatedWorkerCount
            self.mcc = mcc
            self.minorityOwnedBusinessDesignation = minorityOwnedBusinessDesignation
            self.monthlyEstimatedRevenue = monthlyEstimatedRevenue
            self.name = name
            self.productDescription = productDescription
            self.specifiedCommercialTransactionsActUrl = specifiedCommercialTransactionsActUrl
            self.supportAddress = supportAddress
            self.supportEmail = supportEmail
            self.supportPhone = supportPhone
            self.supportUrl = supportUrl
            self.url = url
        }
    }
}

extension StripeContracts2.Accounts.Request.Update {
    public enum BusinessType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case company
        case governmentEntity = "government_entity"
        case individual
        case nonProfit = "non_profit"
    }
}

extension StripeContracts2.Accounts.Request.Update {
    @Form(keys: .snake)
    public struct Capabilities: Hashable, Sendable, Form.Coded {
        public var acssDebitPayments: StripeContracts2.Accounts.Request.Update.Capabilities.AcssDebitPayments?
        public var affirmPayments: StripeContracts2.Accounts.Request.Update.Capabilities.AffirmPayments?
        public var afterpayClearpayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.AfterpayClearpayPayments?
        public var almaPayments: StripeContracts2.Accounts.Request.Update.Capabilities.AlmaPayments?
        public var amazonPayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.AmazonPayPayments?
        public var appDistribution: StripeContracts2.Accounts.Request.Update.Capabilities.AppDistribution?
        public var auBecsDebitPayments: StripeContracts2.Accounts.Request.Update.Capabilities.AuBecsDebitPayments?
        public var bacsDebitPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BacsDebitPayments?
        public var bancontactPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BancontactPayments?
        public var bankTransferPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BankTransferPayments?
        public var billiePayments: StripeContracts2.Accounts.Request.Update.Capabilities.BilliePayments?
        public var bizumPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BizumPayments?
        public var blikPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BlikPayments?
        public var blikRecurringPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BlikRecurringPayments?
        public var boletoPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BoletoPayments?
        public var cardIssuing: StripeContracts2.Accounts.Request.Update.Capabilities.CardIssuing?
        public var cardPayments: StripeContracts2.Accounts.Request.Update.Capabilities.CardPayments?
        public var cartesBancairesPayments: StripeContracts2.Accounts.Request.Update.Capabilities.CartesBancairesPayments?
        public var cashappPayments: StripeContracts2.Accounts.Request.Update.Capabilities.CashappPayments?
        public var cryptoPayments: StripeContracts2.Accounts.Request.Update.Capabilities.CryptoPayments?
        public var epsPayments: StripeContracts2.Accounts.Request.Update.Capabilities.EpsPayments?
        public var fpxPayments: StripeContracts2.Accounts.Request.Update.Capabilities.FpxPayments?
        public var gbBankTransferPayments: StripeContracts2.Accounts.Request.Update.Capabilities.GbBankTransferPayments?
        public var giropayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.GiropayPayments?
        public var grabpayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.GrabpayPayments?
        public var idealPayments: StripeContracts2.Accounts.Request.Update.Capabilities.IdealPayments?
        public var indiaInternationalPayments: StripeContracts2.Accounts.Request.Update.Capabilities.IndiaInternationalPayments?
        public var jcbPayments: StripeContracts2.Accounts.Request.Update.Capabilities.JcbPayments?
        public var jpBankTransferPayments: StripeContracts2.Accounts.Request.Update.Capabilities.JpBankTransferPayments?
        public var kakaoPayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.KakaoPayPayments?
        public var klarnaPayments: StripeContracts2.Accounts.Request.Update.Capabilities.KlarnaPayments?
        public var konbiniPayments: StripeContracts2.Accounts.Request.Update.Capabilities.KonbiniPayments?
        public var krCardPayments: StripeContracts2.Accounts.Request.Update.Capabilities.KrCardPayments?
        public var legacyPayments: StripeContracts2.Accounts.Request.Update.Capabilities.LegacyPayments?
        public var linkPayments: StripeContracts2.Accounts.Request.Update.Capabilities.LinkPayments?
        public var mbWayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.MbWayPayments?
        public var mobilepayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.MobilepayPayments?
        public var multibancoPayments: StripeContracts2.Accounts.Request.Update.Capabilities.MultibancoPayments?
        public var mxBankTransferPayments: StripeContracts2.Accounts.Request.Update.Capabilities.MxBankTransferPayments?
        public var naverPayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.NaverPayPayments?
        public var nzBankAccountBecsDebitPayments: StripeContracts2.Accounts.Request.Update.Capabilities.NzBankAccountBecsDebitPayments?
        public var oxxoPayments: StripeContracts2.Accounts.Request.Update.Capabilities.OxxoPayments?
        public var p24Payments: StripeContracts2.Accounts.Request.Update.Capabilities.P24Payments?
        public var payByBankPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PayByBankPayments?
        public var paycoPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PaycoPayments?
        public var paynowPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PaynowPayments?
        public var paypayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PaypayPayments?
        public var paytoPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PaytoPayments?
        public var pixPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PixPayments?
        public var promptpayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PromptpayPayments?
        public var revolutPayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.RevolutPayPayments?
        public var samsungPayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SamsungPayPayments?
        public var satispayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SatispayPayments?
        public var scalapayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.ScalapayPayments?
        public var sepaBankTransferPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SepaBankTransferPayments?
        public var sepaDebitPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SepaDebitPayments?
        public var sequraPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SequraPayments?
        public var sofortPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SofortPayments?
        public var sunbitPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SunbitPayments?
        public var swishPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SwishPayments?
        @Named("tax_reporting_us_1099_k")
        public var taxReportingUs1099K: StripeContracts2.Accounts.Request.Update.Capabilities.TaxReportingUs1099K?
        @Named("tax_reporting_us_1099_misc")
        public var taxReportingUs1099Misc: StripeContracts2.Accounts.Request.Update.Capabilities.TaxReportingUs1099Misc?
        public var transfers: StripeContracts2.Accounts.Request.Update.Capabilities.Transfers?
        public var treasury: StripeContracts2.Accounts.Request.Update.Capabilities.Treasury?
        public var twintPayments: StripeContracts2.Accounts.Request.Update.Capabilities.TwintPayments?
        public var upiPayments: StripeContracts2.Accounts.Request.Update.Capabilities.UpiPayments?
        public var usBankAccountAchPayments: StripeContracts2.Accounts.Request.Update.Capabilities.UsBankAccountAchPayments?
        public var usBankTransferPayments: StripeContracts2.Accounts.Request.Update.Capabilities.UsBankTransferPayments?
        public var vippsPayments: StripeContracts2.Accounts.Request.Update.Capabilities.VippsPayments?
        public var weroPayments: StripeContracts2.Accounts.Request.Update.Capabilities.WeroPayments?
        public var zipPayments: StripeContracts2.Accounts.Request.Update.Capabilities.ZipPayments?

        @inline(never)
        public init(
            acssDebitPayments: StripeContracts2.Accounts.Request.Update.Capabilities.AcssDebitPayments? = nil,
            affirmPayments: StripeContracts2.Accounts.Request.Update.Capabilities.AffirmPayments? = nil,
            afterpayClearpayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.AfterpayClearpayPayments? = nil,
            almaPayments: StripeContracts2.Accounts.Request.Update.Capabilities.AlmaPayments? = nil,
            amazonPayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.AmazonPayPayments? = nil,
            appDistribution: StripeContracts2.Accounts.Request.Update.Capabilities.AppDistribution? = nil,
            auBecsDebitPayments: StripeContracts2.Accounts.Request.Update.Capabilities.AuBecsDebitPayments? = nil,
            bacsDebitPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BacsDebitPayments? = nil,
            bancontactPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BancontactPayments? = nil,
            bankTransferPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BankTransferPayments? = nil,
            billiePayments: StripeContracts2.Accounts.Request.Update.Capabilities.BilliePayments? = nil,
            bizumPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BizumPayments? = nil,
            blikPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BlikPayments? = nil,
            blikRecurringPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BlikRecurringPayments? = nil,
            boletoPayments: StripeContracts2.Accounts.Request.Update.Capabilities.BoletoPayments? = nil,
            cardIssuing: StripeContracts2.Accounts.Request.Update.Capabilities.CardIssuing? = nil,
            cardPayments: StripeContracts2.Accounts.Request.Update.Capabilities.CardPayments? = nil,
            cartesBancairesPayments: StripeContracts2.Accounts.Request.Update.Capabilities.CartesBancairesPayments? = nil,
            cashappPayments: StripeContracts2.Accounts.Request.Update.Capabilities.CashappPayments? = nil,
            cryptoPayments: StripeContracts2.Accounts.Request.Update.Capabilities.CryptoPayments? = nil,
            epsPayments: StripeContracts2.Accounts.Request.Update.Capabilities.EpsPayments? = nil,
            fpxPayments: StripeContracts2.Accounts.Request.Update.Capabilities.FpxPayments? = nil,
            gbBankTransferPayments: StripeContracts2.Accounts.Request.Update.Capabilities.GbBankTransferPayments? = nil,
            giropayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.GiropayPayments? = nil,
            grabpayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.GrabpayPayments? = nil,
            idealPayments: StripeContracts2.Accounts.Request.Update.Capabilities.IdealPayments? = nil,
            indiaInternationalPayments: StripeContracts2.Accounts.Request.Update.Capabilities.IndiaInternationalPayments? = nil,
            jcbPayments: StripeContracts2.Accounts.Request.Update.Capabilities.JcbPayments? = nil,
            jpBankTransferPayments: StripeContracts2.Accounts.Request.Update.Capabilities.JpBankTransferPayments? = nil,
            kakaoPayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.KakaoPayPayments? = nil,
            klarnaPayments: StripeContracts2.Accounts.Request.Update.Capabilities.KlarnaPayments? = nil,
            konbiniPayments: StripeContracts2.Accounts.Request.Update.Capabilities.KonbiniPayments? = nil,
            krCardPayments: StripeContracts2.Accounts.Request.Update.Capabilities.KrCardPayments? = nil,
            legacyPayments: StripeContracts2.Accounts.Request.Update.Capabilities.LegacyPayments? = nil,
            linkPayments: StripeContracts2.Accounts.Request.Update.Capabilities.LinkPayments? = nil,
            mbWayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.MbWayPayments? = nil,
            mobilepayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.MobilepayPayments? = nil,
            multibancoPayments: StripeContracts2.Accounts.Request.Update.Capabilities.MultibancoPayments? = nil,
            mxBankTransferPayments: StripeContracts2.Accounts.Request.Update.Capabilities.MxBankTransferPayments? = nil,
            naverPayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.NaverPayPayments? = nil,
            nzBankAccountBecsDebitPayments: StripeContracts2.Accounts.Request.Update.Capabilities.NzBankAccountBecsDebitPayments? = nil,
            oxxoPayments: StripeContracts2.Accounts.Request.Update.Capabilities.OxxoPayments? = nil,
            p24Payments: StripeContracts2.Accounts.Request.Update.Capabilities.P24Payments? = nil,
            payByBankPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PayByBankPayments? = nil,
            paycoPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PaycoPayments? = nil,
            paynowPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PaynowPayments? = nil,
            paypayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PaypayPayments? = nil,
            paytoPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PaytoPayments? = nil,
            pixPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PixPayments? = nil,
            promptpayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.PromptpayPayments? = nil,
            revolutPayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.RevolutPayPayments? = nil,
            samsungPayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SamsungPayPayments? = nil,
            satispayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SatispayPayments? = nil,
            scalapayPayments: StripeContracts2.Accounts.Request.Update.Capabilities.ScalapayPayments? = nil,
            sepaBankTransferPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SepaBankTransferPayments? = nil,
            sepaDebitPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SepaDebitPayments? = nil,
            sequraPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SequraPayments? = nil,
            sofortPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SofortPayments? = nil,
            sunbitPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SunbitPayments? = nil,
            swishPayments: StripeContracts2.Accounts.Request.Update.Capabilities.SwishPayments? = nil,
            taxReportingUs1099K: StripeContracts2.Accounts.Request.Update.Capabilities.TaxReportingUs1099K? = nil,
            taxReportingUs1099Misc: StripeContracts2.Accounts.Request.Update.Capabilities.TaxReportingUs1099Misc? = nil,
            transfers: StripeContracts2.Accounts.Request.Update.Capabilities.Transfers? = nil,
            treasury: StripeContracts2.Accounts.Request.Update.Capabilities.Treasury? = nil,
            twintPayments: StripeContracts2.Accounts.Request.Update.Capabilities.TwintPayments? = nil,
            upiPayments: StripeContracts2.Accounts.Request.Update.Capabilities.UpiPayments? = nil,
            usBankAccountAchPayments: StripeContracts2.Accounts.Request.Update.Capabilities.UsBankAccountAchPayments? = nil,
            usBankTransferPayments: StripeContracts2.Accounts.Request.Update.Capabilities.UsBankTransferPayments? = nil,
            vippsPayments: StripeContracts2.Accounts.Request.Update.Capabilities.VippsPayments? = nil,
            weroPayments: StripeContracts2.Accounts.Request.Update.Capabilities.WeroPayments? = nil,
            zipPayments: StripeContracts2.Accounts.Request.Update.Capabilities.ZipPayments? = nil
        ) {
            self.acssDebitPayments = acssDebitPayments
            self.affirmPayments = affirmPayments
            self.afterpayClearpayPayments = afterpayClearpayPayments
            self.almaPayments = almaPayments
            self.amazonPayPayments = amazonPayPayments
            self.appDistribution = appDistribution
            self.auBecsDebitPayments = auBecsDebitPayments
            self.bacsDebitPayments = bacsDebitPayments
            self.bancontactPayments = bancontactPayments
            self.bankTransferPayments = bankTransferPayments
            self.billiePayments = billiePayments
            self.bizumPayments = bizumPayments
            self.blikPayments = blikPayments
            self.blikRecurringPayments = blikRecurringPayments
            self.boletoPayments = boletoPayments
            self.cardIssuing = cardIssuing
            self.cardPayments = cardPayments
            self.cartesBancairesPayments = cartesBancairesPayments
            self.cashappPayments = cashappPayments
            self.cryptoPayments = cryptoPayments
            self.epsPayments = epsPayments
            self.fpxPayments = fpxPayments
            self.gbBankTransferPayments = gbBankTransferPayments
            self.giropayPayments = giropayPayments
            self.grabpayPayments = grabpayPayments
            self.idealPayments = idealPayments
            self.indiaInternationalPayments = indiaInternationalPayments
            self.jcbPayments = jcbPayments
            self.jpBankTransferPayments = jpBankTransferPayments
            self.kakaoPayPayments = kakaoPayPayments
            self.klarnaPayments = klarnaPayments
            self.konbiniPayments = konbiniPayments
            self.krCardPayments = krCardPayments
            self.legacyPayments = legacyPayments
            self.linkPayments = linkPayments
            self.mbWayPayments = mbWayPayments
            self.mobilepayPayments = mobilepayPayments
            self.multibancoPayments = multibancoPayments
            self.mxBankTransferPayments = mxBankTransferPayments
            self.naverPayPayments = naverPayPayments
            self.nzBankAccountBecsDebitPayments = nzBankAccountBecsDebitPayments
            self.oxxoPayments = oxxoPayments
            self.p24Payments = p24Payments
            self.payByBankPayments = payByBankPayments
            self.paycoPayments = paycoPayments
            self.paynowPayments = paynowPayments
            self.paypayPayments = paypayPayments
            self.paytoPayments = paytoPayments
            self.pixPayments = pixPayments
            self.promptpayPayments = promptpayPayments
            self.revolutPayPayments = revolutPayPayments
            self.samsungPayPayments = samsungPayPayments
            self.satispayPayments = satispayPayments
            self.scalapayPayments = scalapayPayments
            self.sepaBankTransferPayments = sepaBankTransferPayments
            self.sepaDebitPayments = sepaDebitPayments
            self.sequraPayments = sequraPayments
            self.sofortPayments = sofortPayments
            self.sunbitPayments = sunbitPayments
            self.swishPayments = swishPayments
            self.taxReportingUs1099K = taxReportingUs1099K
            self.taxReportingUs1099Misc = taxReportingUs1099Misc
            self.transfers = transfers
            self.treasury = treasury
            self.twintPayments = twintPayments
            self.upiPayments = upiPayments
            self.usBankAccountAchPayments = usBankAccountAchPayments
            self.usBankTransferPayments = usBankTransferPayments
            self.vippsPayments = vippsPayments
            self.weroPayments = weroPayments
            self.zipPayments = zipPayments
        }
    }
}

extension StripeContracts2.Accounts.Request.Update {
    @Form(keys: .snake)
    public struct Company: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts2.Accounts.Request.Update.Company.Address?
        public var addressKana: StripeContracts2.Accounts.Request.Update.Company.AddressKana?
        public var addressKanji: StripeContracts2.Accounts.Request.Update.Company.AddressKanji?
        public var administrativeAddress: StripeContracts2.Accounts.Request.Update.Company.AdministrativeAddress?
        public var directorsProvided: Bool?
        public var directorshipDeclaration: StripeContracts2.Accounts.Request.Update.Company.DirectorshipDeclaration?
        public var executivesProvided: Bool?
        public var exportLicenseId: String?
        public var exportPurposeCode: String?
        public var name: String?
        public var nameKana: String?
        public var nameKanji: String?
        public var ownersProvided: Bool?
        public var ownershipDeclaration: StripeContracts2.Accounts.Request.Update.Company.OwnershipDeclaration?
        public var ownershipExemptionReason: Stripe.Change<StripeContracts2.Accounts.Request.Update.Company.OwnershipExemptionReason>?
        public var phone: String?
        public var physicalAddress: StripeContracts2.Accounts.Request.Update.Company.PhysicalAddress?
        public var principalPlaceOfBusiness: StripeContracts2.Accounts.Request.Update.Company.PrincipalPlaceOfBusiness?
        public var registrationDate: Stripe.Change<StripeContracts2.Accounts.Request.Update.Company.RegistrationDate>?
        public var registrationNumber: String?
        public var representativeDeclaration: StripeContracts2.Accounts.Request.Update.Company.RepresentativeDeclaration?
        public var structure: Stripe.Change<StripeContracts2.Accounts.Request.Update.Company.Structure>?
        public var taxId: String?
        public var taxIdRegistrar: String?
        public var vatId: String?
        public var verification: StripeContracts2.Accounts.Request.Update.Company.Verification?

        @inline(never)
        public init(
            address: StripeContracts2.Accounts.Request.Update.Company.Address? = nil,
            addressKana: StripeContracts2.Accounts.Request.Update.Company.AddressKana? = nil,
            addressKanji: StripeContracts2.Accounts.Request.Update.Company.AddressKanji? = nil,
            administrativeAddress: StripeContracts2.Accounts.Request.Update.Company.AdministrativeAddress? = nil,
            directorsProvided: Bool? = nil,
            directorshipDeclaration: StripeContracts2.Accounts.Request.Update.Company.DirectorshipDeclaration? = nil,
            executivesProvided: Bool? = nil,
            exportLicenseId: String? = nil,
            exportPurposeCode: String? = nil,
            name: String? = nil,
            nameKana: String? = nil,
            nameKanji: String? = nil,
            ownersProvided: Bool? = nil,
            ownershipDeclaration: StripeContracts2.Accounts.Request.Update.Company.OwnershipDeclaration? = nil,
            ownershipExemptionReason: Stripe.Change<StripeContracts2.Accounts.Request.Update.Company.OwnershipExemptionReason>? = nil,
            phone: String? = nil,
            physicalAddress: StripeContracts2.Accounts.Request.Update.Company.PhysicalAddress? = nil,
            principalPlaceOfBusiness: StripeContracts2.Accounts.Request.Update.Company.PrincipalPlaceOfBusiness? = nil,
            registrationDate: Stripe.Change<StripeContracts2.Accounts.Request.Update.Company.RegistrationDate>? = nil,
            registrationNumber: String? = nil,
            representativeDeclaration: StripeContracts2.Accounts.Request.Update.Company.RepresentativeDeclaration? = nil,
            structure: Stripe.Change<StripeContracts2.Accounts.Request.Update.Company.Structure>? = nil,
            taxId: String? = nil,
            taxIdRegistrar: String? = nil,
            vatId: String? = nil,
            verification: StripeContracts2.Accounts.Request.Update.Company.Verification? = nil
        ) {
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.administrativeAddress = administrativeAddress
            self.directorsProvided = directorsProvided
            self.directorshipDeclaration = directorshipDeclaration
            self.executivesProvided = executivesProvided
            self.exportLicenseId = exportLicenseId
            self.exportPurposeCode = exportPurposeCode
            self.name = name
            self.nameKana = nameKana
            self.nameKanji = nameKanji
            self.ownersProvided = ownersProvided
            self.ownershipDeclaration = ownershipDeclaration
            self.ownershipExemptionReason = ownershipExemptionReason
            self.phone = phone
            self.physicalAddress = physicalAddress
            self.principalPlaceOfBusiness = principalPlaceOfBusiness
            self.registrationDate = registrationDate
            self.registrationNumber = registrationNumber
            self.representativeDeclaration = representativeDeclaration
            self.structure = structure
            self.taxId = taxId
            self.taxIdRegistrar = taxIdRegistrar
            self.vatId = vatId
            self.verification = verification
        }
    }
}

extension StripeContracts2.Accounts.Request.Update {
    @Form(keys: .snake)
    public struct Documents: Hashable, Sendable, Form.Coded {
        public var bankAccountOwnershipVerification: StripeContracts2.Accounts.Request.Update.Documents.BankAccountOwnershipVerification?
        public var companyLicense: StripeContracts2.Accounts.Request.Update.Documents.CompanyLicense?
        public var companyMemorandumOfAssociation: StripeContracts2.Accounts.Request.Update.Documents.CompanyMemorandumOfAssociation?
        public var companyMinisterialDecree: StripeContracts2.Accounts.Request.Update.Documents.CompanyMinisterialDecree?
        public var companyRegistrationVerification: StripeContracts2.Accounts.Request.Update.Documents.CompanyRegistrationVerification?
        public var companyTaxIdVerification: StripeContracts2.Accounts.Request.Update.Documents.CompanyTaxIdVerification?
        public var proofOfAddress: StripeContracts2.Accounts.Request.Update.Documents.ProofOfAddress?
        public var proofOfBusinessPresence: StripeContracts2.Accounts.Request.Update.Documents.ProofOfBusinessPresence?
        public var proofOfRegistration: StripeContracts2.Accounts.Request.Update.Documents.ProofOfRegistration?
        public var proofOfUltimateBeneficialOwnership: StripeContracts2.Accounts.Request.Update.Documents.ProofOfUltimateBeneficialOwnership?

        public init(
            bankAccountOwnershipVerification: StripeContracts2.Accounts.Request.Update.Documents.BankAccountOwnershipVerification? = nil,
            companyLicense: StripeContracts2.Accounts.Request.Update.Documents.CompanyLicense? = nil,
            companyMemorandumOfAssociation: StripeContracts2.Accounts.Request.Update.Documents.CompanyMemorandumOfAssociation? = nil,
            companyMinisterialDecree: StripeContracts2.Accounts.Request.Update.Documents.CompanyMinisterialDecree? = nil,
            companyRegistrationVerification: StripeContracts2.Accounts.Request.Update.Documents.CompanyRegistrationVerification? = nil,
            companyTaxIdVerification: StripeContracts2.Accounts.Request.Update.Documents.CompanyTaxIdVerification? = nil,
            proofOfAddress: StripeContracts2.Accounts.Request.Update.Documents.ProofOfAddress? = nil,
            proofOfBusinessPresence: StripeContracts2.Accounts.Request.Update.Documents.ProofOfBusinessPresence? = nil,
            proofOfRegistration: StripeContracts2.Accounts.Request.Update.Documents.ProofOfRegistration? = nil,
            proofOfUltimateBeneficialOwnership: StripeContracts2.Accounts.Request.Update.Documents.ProofOfUltimateBeneficialOwnership? = nil
        ) {
            self.bankAccountOwnershipVerification = bankAccountOwnershipVerification
            self.companyLicense = companyLicense
            self.companyMemorandumOfAssociation = companyMemorandumOfAssociation
            self.companyMinisterialDecree = companyMinisterialDecree
            self.companyRegistrationVerification = companyRegistrationVerification
            self.companyTaxIdVerification = companyTaxIdVerification
            self.proofOfAddress = proofOfAddress
            self.proofOfBusinessPresence = proofOfBusinessPresence
            self.proofOfRegistration = proofOfRegistration
            self.proofOfUltimateBeneficialOwnership = proofOfUltimateBeneficialOwnership
        }
    }
}

extension StripeContracts2.Accounts.Request.Update {
    @Form(keys: .snake)
    public struct Groups: Hashable, Sendable, Form.Coded {
        public var paymentsPricing: Stripe.Change<String>?

        public init(paymentsPricing: Stripe.Change<String>? = nil) {
            self.paymentsPricing = paymentsPricing
        }
    }
}

extension StripeContracts2.Accounts.Request.Update {
    @Form(keys: .snake)
    public struct Individual: Hashable, Sendable, Form.Coded {
        public var address: StripeContracts2.Accounts.Request.Update.Individual.Address?
        public var addressKana: StripeContracts2.Accounts.Request.Update.Individual.AddressKana?
        public var addressKanji: StripeContracts2.Accounts.Request.Update.Individual.AddressKanji?
        public var dob: Stripe.Change<StripeContracts2.Accounts.Request.Update.Individual.Dob>?
        public var email: String?
        public var firstName: String?
        public var firstNameKana: String?
        public var firstNameKanji: String?
        public var fullNameAliases: Stripe.Change<[String]>?
        public var gender: String?
        public var idNumber: String?
        public var idNumberSecondary: String?
        public var lastName: String?
        public var lastNameKana: String?
        public var lastNameKanji: String?
        public var maidenName: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var phone: String?
        public var politicalExposure: StripeContracts2.Accounts.Request.Update.Individual.PoliticalExposure?
        public var registeredAddress: StripeContracts2.Accounts.Request.Update.Individual.RegisteredAddress?
        public var relationship: StripeContracts2.Accounts.Request.Update.Individual.Relationship?
        @Named("ssn_last_4")
        public var ssnLast4: String?
        public var verification: StripeContracts2.Accounts.Request.Update.Individual.Verification?

        @inline(never)
        public init(
            address: StripeContracts2.Accounts.Request.Update.Individual.Address? = nil,
            addressKana: StripeContracts2.Accounts.Request.Update.Individual.AddressKana? = nil,
            addressKanji: StripeContracts2.Accounts.Request.Update.Individual.AddressKanji? = nil,
            dob: Stripe.Change<StripeContracts2.Accounts.Request.Update.Individual.Dob>? = nil,
            email: String? = nil,
            firstName: String? = nil,
            firstNameKana: String? = nil,
            firstNameKanji: String? = nil,
            fullNameAliases: Stripe.Change<[String]>? = nil,
            gender: String? = nil,
            idNumber: String? = nil,
            idNumberSecondary: String? = nil,
            lastName: String? = nil,
            lastNameKana: String? = nil,
            lastNameKanji: String? = nil,
            maidenName: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            phone: String? = nil,
            politicalExposure: StripeContracts2.Accounts.Request.Update.Individual.PoliticalExposure? = nil,
            registeredAddress: StripeContracts2.Accounts.Request.Update.Individual.RegisteredAddress? = nil,
            relationship: StripeContracts2.Accounts.Request.Update.Individual.Relationship? = nil,
            ssnLast4: String? = nil,
            verification: StripeContracts2.Accounts.Request.Update.Individual.Verification? = nil
        ) {
            self.address = address
            self.addressKana = addressKana
            self.addressKanji = addressKanji
            self.dob = dob
            self.email = email
            self.firstName = firstName
            self.firstNameKana = firstNameKana
            self.firstNameKanji = firstNameKanji
            self.fullNameAliases = fullNameAliases
            self.gender = gender
            self.idNumber = idNumber
            self.idNumberSecondary = idNumberSecondary
            self.lastName = lastName
            self.lastNameKana = lastNameKana
            self.lastNameKanji = lastNameKanji
            self.maidenName = maidenName
            self.metadata = metadata
            self.phone = phone
            self.politicalExposure = politicalExposure
            self.registeredAddress = registeredAddress
            self.relationship = relationship
            self.ssnLast4 = ssnLast4
            self.verification = verification
        }
    }
}

extension StripeContracts2.Accounts.Request.Update {
    @Form(keys: .snake)
    public struct Settings: Hashable, Sendable, Form.Coded {
        public var bacsDebitPayments: StripeContracts2.Accounts.Request.Update.Settings.BacsDebitPayments?
        public var branding: StripeContracts2.Accounts.Request.Update.Settings.Branding?
        public var cardIssuing: StripeContracts2.Accounts.Request.Update.Settings.CardIssuing?
        public var cardPayments: StripeContracts2.Accounts.Request.Update.Settings.CardPayments?
        public var invoices: StripeContracts2.Accounts.Request.Update.Settings.Invoices?
        public var payments: StripeContracts2.Accounts.Request.Update.Settings.Payments?
        public var payouts: StripeContracts2.Accounts.Request.Update.Settings.Payouts?
        public var paypayPayments: StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments?
        public var sepaDebitPayments: StripeContracts2.Accounts.Request.Update.Settings.SepaDebitPayments?
        public var treasury: StripeContracts2.Accounts.Request.Update.Settings.Treasury?

        public init(
            bacsDebitPayments: StripeContracts2.Accounts.Request.Update.Settings.BacsDebitPayments? = nil,
            branding: StripeContracts2.Accounts.Request.Update.Settings.Branding? = nil,
            cardIssuing: StripeContracts2.Accounts.Request.Update.Settings.CardIssuing? = nil,
            cardPayments: StripeContracts2.Accounts.Request.Update.Settings.CardPayments? = nil,
            invoices: StripeContracts2.Accounts.Request.Update.Settings.Invoices? = nil,
            payments: StripeContracts2.Accounts.Request.Update.Settings.Payments? = nil,
            payouts: StripeContracts2.Accounts.Request.Update.Settings.Payouts? = nil,
            paypayPayments: StripeContracts2.Accounts.Request.Update.Settings.PaypayPayments? = nil,
            sepaDebitPayments: StripeContracts2.Accounts.Request.Update.Settings.SepaDebitPayments? = nil,
            treasury: StripeContracts2.Accounts.Request.Update.Settings.Treasury? = nil
        ) {
            self.bacsDebitPayments = bacsDebitPayments
            self.branding = branding
            self.cardIssuing = cardIssuing
            self.cardPayments = cardPayments
            self.invoices = invoices
            self.payments = payments
            self.payouts = payouts
            self.paypayPayments = paypayPayments
            self.sepaDebitPayments = sepaDebitPayments
            self.treasury = treasury
        }
    }
}

extension StripeContracts2.Accounts.Request.Update {
    @Form(keys: .snake)
    public struct TosAcceptance: Hashable, Sendable, Form.Coded {
        public var date: Int64?
        public var ip: String?
        public var serviceAgreement: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, serviceAgreement: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.serviceAgreement = serviceAgreement
            self.userAgent = userAgent
        }
    }
}

extension StripeContracts2.Accounts.Request.LoginLinksHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Accounts.Request.LoginLinksHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Request.RejectHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Accounts.Request.RejectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Accounts.Request.Reject.PayoutsAction {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Reject.Reason {
    public var description: String { rawValue }
}

extension StripeContracts2.Accounts.Request.Reject {
    public enum PayoutsAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case pause
    }
}

extension StripeContracts2.Accounts.Request.Reject {
    public enum Reason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case credit
        case fraudNoIntentToFulfill = "fraud_no_intent_to_fulfill"
        case fraudOther = "fraud_other"
        case fraudPaymentMethodCasher = "fraud_payment_method_casher"
        case fraudPaymentMethodTester = "fraud_payment_method_tester"
        case other
        case termsOfService = "terms_of_service"
    }
}

extension StripeContracts2.Accounts.Request.UnrejectHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Accounts.Request.UnrejectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
