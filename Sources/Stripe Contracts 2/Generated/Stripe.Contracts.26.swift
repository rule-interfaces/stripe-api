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
public import Stripe_Types_7

extension StripeContracts2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreditGrants: CreditGrants.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts2.Billing.CreditGrants.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.Billing.CreditGrants.Reply.List
            func create(
                _ headers: StripeContracts2.Billing.CreditGrants.Request.CreateHeaders,
                _ request: StripeContracts2.Billing.CreditGrants.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.BillingCreditGrant
            func get(id: String, _ query: StripeContracts2.Billing.CreditGrants.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.BillingCreditGrant
            func update(
                id: String,
                _ headers: StripeContracts2.Billing.CreditGrants.Request.UpdateHeaders,
                _ request: StripeContracts2.Billing.CreditGrants.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.BillingCreditGrant
            func expire(
                id: String,
                _ headers: StripeContracts2.Billing.CreditGrants.Request.ExpireHeaders,
                _ request: StripeContracts2.Billing.CreditGrants.Request.Expire
            ) async throws(Stripe.Failure) -> Stripe.BillingCreditGrant
            func void(
                id: String,
                _ headers: StripeContracts2.Billing.CreditGrants.Request.VoidHeaders,
                _ request: StripeContracts2.Billing.CreditGrants.Request.Void
            ) async throws(Stripe.Failure) -> Stripe.BillingCreditGrant
        }
    }
}

extension StripeContracts2.Billing.CreditGrants: HTTP.Interface {}

extension StripeContracts2.Billing.CreditGrants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/credit_grants"
        HTTP.Query.form(StripeContracts2.Billing.CreditGrants.Request.ListQuery.self)
    }
}

extension StripeContracts2.Billing.CreditGrants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/credit_grants"
        HTTP.Header.record(StripeContracts2.Billing.CreditGrants.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.CreditGrants.Request.Create.self)
    }
}

extension StripeContracts2.Billing.CreditGrants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/credit_grants"
        \.id
        HTTP.Query.form(StripeContracts2.Billing.CreditGrants.Request.GetQuery.self)
    }
}

extension StripeContracts2.Billing.CreditGrants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/credit_grants"
        \.id
        HTTP.Header.record(StripeContracts2.Billing.CreditGrants.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.CreditGrants.Request.Update.self)
    }
}

extension StripeContracts2.Billing.CreditGrants.Expire: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/credit_grants"
        \.id
        "expire"
        HTTP.Header.record(StripeContracts2.Billing.CreditGrants.Request.ExpireHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.CreditGrants.Request.Expire.self)
    }
}

extension StripeContracts2.Billing.CreditGrants.Void: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/credit_grants"
        \.id
        "void"
        HTTP.Header.record(StripeContracts2.Billing.CreditGrants.Request.VoidHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.CreditGrants.Request.Void.self)
    }
}

extension StripeContracts2.Billing.CreditGrants {
    public enum Request {}
}

extension StripeContracts2.Billing.CreditGrants.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var customer: String?
        public var customerAccount: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(customer: String? = nil, customerAccount: String? = nil, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.customer = customer
            self.customerAccount = customerAccount
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: StripeContracts2.Billing.CreditGrants.Request.Create.Amount
        public var applicabilityConfig: StripeContracts2.Billing.CreditGrants.Request.Create.ApplicabilityConfig
        public var category: StripeContracts2.Billing.CreditGrants.Request.Create.Category?
        public var customer: String?
        public var customerAccount: String?
        public var effectiveAt: Int64?
        public var expand: [String]?
        public var expiresAt: Int64?
        public var metadata: [String: String]?
        public var name: String?
        public var priority: Int64?

        public init(
            amount: StripeContracts2.Billing.CreditGrants.Request.Create.Amount,
            applicabilityConfig: StripeContracts2.Billing.CreditGrants.Request.Create.ApplicabilityConfig,
            category: StripeContracts2.Billing.CreditGrants.Request.Create.Category? = nil,
            customer: String? = nil,
            customerAccount: String? = nil,
            effectiveAt: Int64? = nil,
            expand: [String]? = nil,
            expiresAt: Int64? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            priority: Int64? = nil
        ) {
            self.amount = amount
            self.applicabilityConfig = applicabilityConfig
            self.category = category
            self.customer = customer
            self.customerAccount = customerAccount
            self.effectiveAt = effectiveAt
            self.expand = expand
            self.expiresAt = expiresAt
            self.metadata = metadata
            self.name = name
            self.priority = priority
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var expiresAt: Stripe.Change<Int64>?
        public var metadata: [String: String]?

        public init(expand: [String]? = nil, expiresAt: Stripe.Change<Int64>? = nil, metadata: [String: String]? = nil) {
            self.expand = expand
            self.expiresAt = expiresAt
            self.metadata = metadata
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request {
    public struct ExpireHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request {
    @Form(keys: .snake)
    public struct Expire: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request {
    public struct VoidHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request {
    @Form(keys: .snake)
    public struct Void: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.CreditGrants {
    public enum Reply {}
}

extension StripeContracts2.Billing.CreditGrants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.BillingCreditGrant]
        public var hasMore: Bool
        public let object: StripeContracts2.Billing.CreditGrants.Reply.List.Object
        public var url: String

        public init(data: [Stripe.BillingCreditGrant], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.BillingCreditGrant], hasMore: Bool, object: StripeContracts2.Billing.CreditGrants.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.CreditGrants.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts2.Billing.CreditGrants.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.CreditGrants.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request.Create.Amount.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.CreditGrants.Request.Create.Amount {
    @Form(keys: .snake)
    public struct Monetary: Hashable, Sendable, Form.Coded {
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var value: Int64

        public init(currency: Coder::Coder.Text<ISO.`4217`.Code>, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request.Create.Amount {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case monetary
    }
}

extension StripeContracts2.Billing.CreditGrants.Request.Create.ApplicabilityConfig.Scope {
    @Form(keys: .snake)
    public struct Prices: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request.Create.ApplicabilityConfig {
    @Form(keys: .snake)
    public struct Scope: Hashable, Sendable, Form.Coded {
        public var priceType: String?
        public var prices: [StripeContracts2.Billing.CreditGrants.Request.Create.ApplicabilityConfig.Scope.Prices]?

        public init(priceType: String? = nil, prices: [StripeContracts2.Billing.CreditGrants.Request.Create.ApplicabilityConfig.Scope.Prices]? = nil) {
            self.priceType = priceType
            self.prices = prices
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request.Create.Category {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.CreditGrants.Request.Create {
    @Form(keys: .snake)
    public struct Amount: Hashable, Sendable, Form.Coded {
        public let type: StripeContracts2.Billing.CreditGrants.Request.Create.Amount.TypeValue
        public var monetary: StripeContracts2.Billing.CreditGrants.Request.Create.Amount.Monetary?

        public init(monetary: StripeContracts2.Billing.CreditGrants.Request.Create.Amount.Monetary? = nil) {
            self.monetary = monetary
            self.type = .monetary
        }

        private init(type: StripeContracts2.Billing.CreditGrants.Request.Create.Amount.TypeValue, monetary: StripeContracts2.Billing.CreditGrants.Request.Create.Amount.Monetary?) {
            self.type = type
            self.monetary = monetary
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request.Create {
    @Form(keys: .snake)
    public struct ApplicabilityConfig: Hashable, Sendable, Form.Coded {
        public var scope: StripeContracts2.Billing.CreditGrants.Request.Create.ApplicabilityConfig.Scope

        public init(scope: StripeContracts2.Billing.CreditGrants.Request.Create.ApplicabilityConfig.Scope) {
            self.scope = scope
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request.Create {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case promotional
    }
}

extension StripeContracts2.Billing.CreditGrants.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.CreditGrants.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request.ExpireHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.CreditGrants.Request.ExpireHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.CreditGrants.Request.VoidHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.CreditGrants.Request.VoidHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
