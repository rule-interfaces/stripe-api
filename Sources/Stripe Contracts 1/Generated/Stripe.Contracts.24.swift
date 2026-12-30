public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_4

extension StripeContracts1.V2.MoneyManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutboundPayments: OutboundPayments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.OutboundPayments.Reply.List
            func create(
                _ headers: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.CreateHeaders,
                _ request: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundPayment
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundPayment
            func cancel(id: String, _ headers: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.CancelHeaders) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementOutboundPayment
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments: HTTP.Interface {}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/outbound_payments"
        HTTP.Query.form(StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/outbound_payments"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.CreateHeaders.self)
        HTTP.Body.json(StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/outbound_payments"
        \.id
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/outbound_payments"
        \.id
        "cancel"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.CancelHeaders.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments {
    public enum Request {}
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.ListQuery.Created?
        public var limit: Int64?
        public var page: String?
        public var recipient: String?
        public var status: [StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.ListQuery.Status]?

        public init(
            created: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.ListQuery.Created? = nil,
            limit: Int64? = nil,
            page: String? = nil,
            recipient: String? = nil,
            status: [StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.ListQuery.Status]? = nil
        ) {
            self.created = created
            self.limit = limit
            self.page = page
            self.recipient = recipient
            self.status = status
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.Amount
        public var from: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.From
        public var to: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To
        public var description: String?
        public var metadata: [String: String]?
        public var recipientNotification: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.RecipientNotification?
        public var recipientVerification: String?
        public var statementDescriptor: String?

        public init(
            amount: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.Amount,
            from: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.From,
            to: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To,
            description: String? = nil,
            metadata: [String: String]? = nil,
            recipientNotification: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.RecipientNotification? = nil,
            recipientVerification: String? = nil,
            statementDescriptor: String? = nil
        ) {
            self.amount = amount
            self.from = from
            self.to = to
            self.description = description
            self.metadata = metadata
            self.recipientNotification = recipientNotification
            self.recipientVerification = recipientVerification
            self.statementDescriptor = statementDescriptor
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments {
    public enum Reply {}
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2MoneyManagementOutboundPayment]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2MoneyManagementOutboundPayment], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.ListQuery {
    @Form(keys: .snake)
    public struct Created: Hashable, Sendable, Form.Coded {
        public var gt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var gte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            gt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case failed
        case posted
        case processing
        case returned
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.RecipientNotification.Setting {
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

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.RecipientNotification {
    public enum Setting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case none
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission {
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

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach {
    public enum Submission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nextDay
        case sameDay
        case other(String)
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ach: Hashable, Sendable, JSON.Coded {
        public var submission: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission?
        public var transactionPurpose: String?

        public init(
            submission: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach.Submission? = nil,
            transactionPurpose: String? = nil
        ) {
            self.submission = submission
            self.transactionPurpose = transactionPurpose
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworks {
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

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferredNetworkOptions: Hashable, Sendable, JSON.Coded {
        public var ach: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach?

        public init(ach: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions.Ach? = nil) {
            self.ach = ach
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount {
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

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        public var preferredNetworkOptions: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions?
        public var preferredNetworks: [StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworks]?

        public init(
            preferredNetworkOptions: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworkOptions? = nil,
            preferredNetworks: [StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount.PreferredNetworks]? = nil
        ) {
            self.preferredNetworkOptions = preferredNetworkOptions
            self.preferredNetworks = preferredNetworks
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutMethodOptions: Hashable, Sendable, JSON.Coded {
        public var bankAccount: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount?

        public init(bankAccount: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions.BankAccount? = nil) {
            self.bankAccount = bankAccount
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create {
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

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create {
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

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientNotification: Hashable, Sendable, JSON.Coded {
        public var setting: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.RecipientNotification.Setting

        public init(setting: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.RecipientNotification.Setting) {
            self.setting = setting
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct To: Hashable, Sendable, JSON.Coded {
        public var recipient: String
        public var currency: String?
        public var payoutMethod: String?
        public var payoutMethodOptions: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions?

        public init(
            recipient: String,
            currency: String? = nil,
            payoutMethod: String? = nil,
            payoutMethodOptions: StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.Create.To.PayoutMethodOptions? = nil
        ) {
            self.recipient = recipient
            self.currency = currency
            self.payoutMethod = payoutMethod
            self.payoutMethodOptions = payoutMethodOptions
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.CancelHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.OutboundPayments.Request.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
