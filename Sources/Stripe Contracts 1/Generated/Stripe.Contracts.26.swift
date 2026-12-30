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
    public struct PayoutIntents: PayoutIntents.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.PayoutIntents.Reply.List
            func create(
                _ headers: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.CreateHeaders,
                _ request: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent
            func update(
                id: String,
                _ headers: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.UpdateHeaders,
                _ request: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent
            func cancel(id: String, _ headers: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.CancelHeaders) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent
            func confirm(id: String, _ headers: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.ConfirmHeaders) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent
            func refreshFxQuote(
                id: String,
                _ headers: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.RefreshFxQuoteHeaders
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent
            func refreshRecipientVerification(
                id: String,
                _ headers: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.RefreshRecipientVerificationHeaders
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutIntent
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents: HTTP.Interface {}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/payout_intents"
        HTTP.Query.form(StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/payout_intents"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/payout_intents"
        \.id
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/payout_intents"
        \.id
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.UpdateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/payout_intents"
        \.id
        "cancel"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.CancelHeaders.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Confirm: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/payout_intents"
        \.id
        "confirm"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.ConfirmHeaders.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.RefreshFxQuote: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/payout_intents"
        \.id
        "refresh_fx_quote"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.RefreshFxQuoteHeaders.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.RefreshRecipientVerification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/payout_intents"
        \.id
        "refresh_recipient_verification"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.RefreshRecipientVerificationHeaders.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents {
    public enum Request {}
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request {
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

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.Amount
        public var from: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.From
        public var to: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To
        public var confirmationMethod: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.ConfirmationMethod?
        public var description: String?
        public var metadata: [String: String]?
        public var recipientNotification: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.RecipientNotification?
        public var scheduleOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.ScheduleOptions?
        public var statementDescriptor: String?

        public init(
            amount: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.Amount,
            from: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.From,
            to: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To,
            confirmationMethod: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.ConfirmationMethod? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            recipientNotification: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.RecipientNotification? = nil,
            scheduleOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.ScheduleOptions? = nil,
            statementDescriptor: String? = nil
        ) {
            self.amount = amount
            self.from = from
            self.to = to
            self.confirmationMethod = confirmationMethod
            self.description = description
            self.metadata = metadata
            self.recipientNotification = recipientNotification
            self.scheduleOptions = scheduleOptions
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: [String: String]?
        public var recipientNotification: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.RecipientNotification?
        public var scheduleOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.ScheduleOptions?
        public var statementDescriptor: String?
        public var to: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To?

        public init(
            description: String? = nil,
            metadata: [String: String]? = nil,
            recipientNotification: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.RecipientNotification? = nil,
            scheduleOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.ScheduleOptions? = nil,
            statementDescriptor: String? = nil,
            to: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To? = nil
        ) {
            self.description = description
            self.metadata = metadata
            self.recipientNotification = recipientNotification
            self.scheduleOptions = scheduleOptions
            self.statementDescriptor = statementDescriptor
            self.to = to
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request {
    public struct ConfirmHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request {
    public struct RefreshFxQuoteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request {
    public struct RefreshRecipientVerificationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents {
    public enum Reply {}
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2MoneyManagementPayoutIntent]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2MoneyManagementPayoutIntent], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.ConfirmationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.RecipientNotification.Setting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "configured": .configured
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .configured: "configured"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.RecipientNotification {
    public enum Setting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case none
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "next_day": .nextDay
            case "same_day": .sameDay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nextDay: "next_day"
        case .sameDay: "same_day"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach {
    public enum Submission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nextDay
        case sameDay
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ach: Hashable, Sendable, JSON.Coded {
        public var submission: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission?
        public var transactionPurpose: String?

        public init(
            submission: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission? = nil,
            transactionPurpose: String? = nil
        ) {
            self.submission = submission
            self.transactionPurpose = transactionPurpose
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "fedwire": .fedwire
            case "fps": .fps
            case "rtp": .rtp
            case "sepa": .sepa
            case "sepa_instant": .sepaInstant
            case "swift": .swift
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .fedwire: "fedwire"
        case .fps: "fps"
        case .rtp: "rtp"
        case .sepa: "sepa"
        case .sepaInstant: "sepa_instant"
        case .swift: "swift"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferredNetworkOptions: Hashable, Sendable, JSON.Coded {
        public var ach: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach?

        public init(ach: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach? = nil) {
            self.ach = ach
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount {
    public enum PreferredNetworks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case fedwire
        case fps
        case rtp
        case sepa
        case sepaInstant
        case swift
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var preferredNetworkOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions?
        public var preferredNetworks: [StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworks]?

        public init(
            preferredNetworkOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions? = nil,
            preferredNetworks: [StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworks]? = nil
        ) {
            self.preferredNetworkOptions = preferredNetworkOptions
            self.preferredNetworks = preferredNetworks
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutMethodOptions: Hashable, Sendable, JSON.Coded {
        public var bankAccount: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount?

        public init(bankAccount: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions.BankAccount? = nil) {
            self.bankAccount = bankAccount
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create {
    public enum ConfirmationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var financialAccount: String

        public init(currency: String, financialAccount: String) {
            self.currency = currency
            self.financialAccount = financialAccount
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientNotification: Hashable, Sendable, JSON.Coded {
        public var setting: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.RecipientNotification.Setting

        public init(setting: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.RecipientNotification.Setting) {
            self.setting = setting
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleOptions: Hashable, Sendable, JSON.Coded {
        public var executeOn: String?

        public init(executeOn: String? = nil) {
            self.executeOn = executeOn
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct To: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var payoutMethod: String?
        public var payoutMethodOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions?
        public var recipient: String?

        public init(
            currency: String? = nil,
            payoutMethod: String? = nil,
            payoutMethodOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Create.To.PayoutMethodOptions? = nil,
            recipient: String? = nil
        ) {
            self.currency = currency
            self.payoutMethod = payoutMethod
            self.payoutMethodOptions = payoutMethodOptions
            self.recipient = recipient
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.RecipientNotification.Setting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "configured": .configured
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .configured: "configured"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.RecipientNotification {
    public enum Setting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case none
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "next_day": .nextDay
            case "same_day": .sameDay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nextDay: "next_day"
        case .sameDay: "same_day"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach {
    public enum Submission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nextDay
        case sameDay
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ach: Hashable, Sendable, JSON.Coded {
        public var submission: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission?
        public var transactionPurpose: String?

        public init(
            submission: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission? = nil,
            transactionPurpose: String? = nil
        ) {
            self.submission = submission
            self.transactionPurpose = transactionPurpose
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount.PreferredNetworks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "fedwire": .fedwire
            case "fps": .fps
            case "rtp": .rtp
            case "sepa": .sepa
            case "sepa_instant": .sepaInstant
            case "swift": .swift
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .fedwire: "fedwire"
        case .fps: "fps"
        case .rtp: "rtp"
        case .sepa: "sepa"
        case .sepaInstant: "sepa_instant"
        case .swift: "swift"
        case .other(let value): value
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferredNetworkOptions: Hashable, Sendable, JSON.Coded {
        public var ach: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach?

        public init(ach: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach? = nil) {
            self.ach = ach
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount {
    public enum PreferredNetworks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case fedwire
        case fps
        case rtp
        case sepa
        case sepaInstant
        case swift
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var preferredNetworkOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions?
        public var preferredNetworks: [StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount.PreferredNetworks]?

        public init(
            preferredNetworkOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions? = nil,
            preferredNetworks: [StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount.PreferredNetworks]? = nil
        ) {
            self.preferredNetworkOptions = preferredNetworkOptions
            self.preferredNetworks = preferredNetworks
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutMethodOptions: Hashable, Sendable, JSON.Coded {
        public var bankAccount: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount?

        public init(bankAccount: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions.BankAccount? = nil) {
            self.bankAccount = bankAccount
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientNotification: Hashable, Sendable, JSON.Coded {
        public var setting: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.RecipientNotification.Setting

        public init(setting: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.RecipientNotification.Setting) {
            self.setting = setting
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleOptions: Hashable, Sendable, JSON.Coded {
        public var executeOn: String?

        public init(executeOn: String? = nil) {
            self.executeOn = executeOn
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct To: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var payoutMethod: String?
        public var payoutMethodOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions?
        public var recipient: String?

        public init(
            currency: String? = nil,
            payoutMethod: String? = nil,
            payoutMethodOptions: StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.Update.To.PayoutMethodOptions? = nil,
            recipient: String? = nil
        ) {
            self.currency = currency
            self.payoutMethod = payoutMethod
            self.payoutMethodOptions = payoutMethodOptions
            self.recipient = recipient
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.ConfirmHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.ConfirmHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.RefreshFxQuoteHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.RefreshFxQuoteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.RefreshRecipientVerificationHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.PayoutIntents.Request.RefreshRecipientVerificationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
