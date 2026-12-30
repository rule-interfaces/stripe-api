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
public import Stripe_Types_5

extension StripeContracts1.V2.MoneyManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutboundSetupIntents: OutboundSetupIntents.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.ListQuery
            ) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Reply.List
            func create(
                _ headers: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.CreateHeaders,
                _ request: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundSetupIntent
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundSetupIntent
            func update(
                id: String,
                _ headers: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.UpdateHeaders,
                _ request: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundSetupIntent
            func cancel(
                id: String,
                _ headers: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.CancelHeaders
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundSetupIntent
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents: HTTP.Interface {}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/outbound_setup_intents"
        HTTP.Query.form(StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/outbound_setup_intents"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/outbound_setup_intents"
        \.id
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/outbound_setup_intents"
        \.id
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.UpdateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/outbound_setup_intents"
        \.id
        "cancel"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.CancelHeaders.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents {
    public enum Request {}
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request {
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

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var payoutMethod: String?
        public var payoutMethodData: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData?
        public var usageIntent: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.UsageIntent?

        public init(
            payoutMethod: String? = nil,
            payoutMethodData: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData? = nil,
            usageIntent: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.UsageIntent? = nil
        ) {
            self.payoutMethod = payoutMethod
            self.payoutMethodData = payoutMethodData
            self.usageIntent = usageIntent
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var payoutMethod: String?
        public var payoutMethodData: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData?

        public init(payoutMethod: String? = nil, payoutMethodData: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData? = nil) {
            self.payoutMethod = payoutMethod
            self.payoutMethodData = payoutMethodData
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents {
    public enum Reply {}
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2MoneyManagementOutboundSetupIntent]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2MoneyManagementOutboundSetupIntent], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData.BankAccount.BankAccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checking": .checking
            case "futsu": .futsu
            case "savings": .savings
            case "toza": .toza
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "checking"
        case .futsu: "futsu"
        case .savings: "savings"
        case .toza: "toza"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData.BankAccount {
    public enum BankAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case futsu
        case savings
        case toza
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank_account": .bankAccount
            case "card": .card
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "bank_account"
        case .card: "card"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var accountNumber: String
        public var country: String
        public var currency: String
        public var bankAccountType: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData.BankAccount.BankAccountType?
        public var branchNumber: String?
        public var routingNumber: String?
        public var swiftCode: String?

        public init(
            accountNumber: String,
            country: String,
            currency: String,
            bankAccountType: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData.BankAccount.BankAccountType? = nil,
            branchNumber: String? = nil,
            routingNumber: String? = nil,
            swiftCode: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.country = country
            self.currency = currency
            self.bankAccountType = bankAccountType
            self.branchNumber = branchNumber
            self.routingNumber = routingNumber
            self.swiftCode = swiftCode
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var expMonth: String
        public var expYear: String
        public var number: String

        public init(currency: String, expMonth: String, expYear: String, number: String) {
            self.currency = currency
            self.expMonth = expMonth
            self.expYear = expYear
            self.number = number
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case card
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.UsageIntent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment": .payment
            case "transfer": .transfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payment: "payment"
        case .transfer: "transfer"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutMethodData: Hashable, Sendable, JSON.Coded {
        public var type: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData.TypeValue
        public var bankAccount: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData.BankAccount?
        public var card: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData.Card?

        public init(
            type: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData.TypeValue,
            bankAccount: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData.BankAccount? = nil,
            card: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create.PayoutMethodData.Card? = nil
        ) {
            self.type = type
            self.bankAccount = bankAccount
            self.card = card
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Create {
    public enum UsageIntent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payment
        case transfer
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData.BankAccount.BankAccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checking": .checking
            case "futsu": .futsu
            case "savings": .savings
            case "toza": .toza
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "checking"
        case .futsu: "futsu"
        case .savings: "savings"
        case .toza: "toza"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData.BankAccount {
    public enum BankAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case futsu
        case savings
        case toza
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank_account": .bankAccount
            case "card": .card
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "bank_account"
        case .card: "card"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var accountNumber: String
        public var country: String
        public var currency: String
        public var bankAccountType: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData.BankAccount.BankAccountType?
        public var branchNumber: String?
        public var routingNumber: String?
        public var swiftCode: String?

        public init(
            accountNumber: String,
            country: String,
            currency: String,
            bankAccountType: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData.BankAccount.BankAccountType? = nil,
            branchNumber: String? = nil,
            routingNumber: String? = nil,
            swiftCode: String? = nil
        ) {
            self.accountNumber = accountNumber
            self.country = country
            self.currency = currency
            self.bankAccountType = bankAccountType
            self.branchNumber = branchNumber
            self.routingNumber = routingNumber
            self.swiftCode = swiftCode
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var expMonth: String?
        public var expYear: String?
        public var number: String?

        public init(currency: String? = nil, expMonth: String? = nil, expYear: String? = nil, number: String? = nil) {
            self.currency = currency
            self.expMonth = expMonth
            self.expYear = expYear
            self.number = number
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case card
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutMethodData: Hashable, Sendable, JSON.Coded {
        public var type: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData.TypeValue
        public var bankAccount: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData.BankAccount?
        public var card: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData.Card?

        public init(
            type: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData.TypeValue,
            bankAccount: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData.BankAccount? = nil,
            card: StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.Update.PayoutMethodData.Card? = nil
        ) {
            self.type = type
            self.bankAccount = bankAccount
            self.card = card
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.OutboundSetupIntents.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
