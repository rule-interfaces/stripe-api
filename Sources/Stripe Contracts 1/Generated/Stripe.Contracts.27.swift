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
    public struct PayoutMethods: PayoutMethods.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts1.V2.MoneyManagement.PayoutMethods.Reply.List
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutMethod
            func archive(id: String, _ headers: StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ArchiveHeaders) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutMethod
            func unarchive(id: String, _ headers: StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.UnarchiveHeaders) async throws(Stripe.Failure) -> Stripe.V2MoneyManagementPayoutMethod
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods: HTTP.Interface {}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/payout_methods"
        HTTP.Query.form(StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/money_management/payout_methods"
        \.id
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/payout_methods"
        \.id
        "archive"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ArchiveHeaders.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/money_management/payout_methods"
        \.id
        "unarchive"
        HTTP.Header.record(StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.UnarchiveHeaders.self)
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods {
    public enum Request {}
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var page: String?
        public var usageStatus: StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery.UsageStatus?

        public init(limit: Int64? = nil, page: String? = nil, usageStatus: StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery.UsageStatus? = nil) {
            self.limit = limit
            self.page = page
            self.usageStatus = usageStatus
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Request {
    public struct ArchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Request {
    public struct UnarchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods {
    public enum Reply {}
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2MoneyManagementPayoutMethod]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2MoneyManagementPayoutMethod], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery.UsageStatus.Payments {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery.UsageStatus.Transfers {
    public var description: String { rawValue }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery.UsageStatus {
    public enum Payments: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case eligible
        case ineligible
        case invalid
        case requiresAction = "requires_action"
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery.UsageStatus {
    public enum Transfers: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case eligible
        case ineligible
        case invalid
        case requiresAction = "requires_action"
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery {
    @Form(keys: .snake)
    public struct UsageStatus: Hashable, Sendable, Form.Coded {
        public var payments: [StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery.UsageStatus.Payments]?
        public var transfers: [StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery.UsageStatus.Transfers]?

        public init(
            payments: [StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery.UsageStatus.Payments]? = nil,
            transfers: [StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ListQuery.UsageStatus.Transfers]? = nil
        ) {
            self.payments = payments
            self.transfers = transfers
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ArchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.ArchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.UnarchiveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts1.V2.MoneyManagement.PayoutMethods.Request.UnarchiveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
