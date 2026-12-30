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

extension StripeContracts2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeedbackOptions: FeedbackOptions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts2.Billing.FeedbackOptions.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.Billing.FeedbackOptions.Reply.List
            func create(
                _ headers: StripeContracts2.Billing.FeedbackOptions.Request.CreateHeaders,
                _ request: StripeContracts2.Billing.FeedbackOptions.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.BillingFeedbackOption
            func get(id: String, _ query: StripeContracts2.Billing.FeedbackOptions.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.BillingFeedbackOption
            func update(
                id: String,
                _ headers: StripeContracts2.Billing.FeedbackOptions.Request.UpdateHeaders,
                _ request: StripeContracts2.Billing.FeedbackOptions.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.BillingFeedbackOption
            func deactivate(
                id: String,
                _ headers: StripeContracts2.Billing.FeedbackOptions.Request.DeactivateHeaders,
                _ request: StripeContracts2.Billing.FeedbackOptions.Request.Deactivate
            ) async throws(Stripe.Failure) -> Stripe.BillingFeedbackOption
        }
    }
}

extension StripeContracts2.Billing.FeedbackOptions: HTTP.Interface {}

extension StripeContracts2.Billing.FeedbackOptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/feedback_options"
        HTTP.Query.form(StripeContracts2.Billing.FeedbackOptions.Request.ListQuery.self)
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/feedback_options"
        HTTP.Header.record(StripeContracts2.Billing.FeedbackOptions.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.FeedbackOptions.Request.Create.self)
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/feedback_options"
        \.id
        HTTP.Query.form(StripeContracts2.Billing.FeedbackOptions.Request.GetQuery.self)
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/feedback_options"
        \.id
        HTTP.Header.record(StripeContracts2.Billing.FeedbackOptions.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.FeedbackOptions.Request.Update.self)
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Deactivate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/feedback_options"
        \.id
        "deactivate"
        HTTP.Header.record(StripeContracts2.Billing.FeedbackOptions.Request.DeactivateHeaders.self)
        HTTP.Body.form(StripeContracts2.Billing.FeedbackOptions.Request.Deactivate.self)
    }
}

extension StripeContracts2.Billing.FeedbackOptions {
    public enum Request {}
}

extension StripeContracts2.Billing.FeedbackOptions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var status: StripeContracts2.Billing.FeedbackOptions.Request.ListQuery.Status?

        public init(
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            status: StripeContracts2.Billing.FeedbackOptions.Request.ListQuery.Status? = nil
        ) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.status = status
        }
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var description: String
        public var expand: [String]?

        public init(description: String, expand: [String]? = nil) {
            self.description = description
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var description: String?
        public var expand: [String]?

        public init(description: String? = nil, expand: [String]? = nil) {
            self.description = description
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Request {
    public struct DeactivateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Request {
    @Form(keys: .snake)
    public struct Deactivate: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.Billing.FeedbackOptions {
    public enum Reply {}
}

extension StripeContracts2.Billing.FeedbackOptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.BillingFeedbackOption]
        public var hasMore: Bool
        public let object: StripeContracts2.Billing.FeedbackOptions.Reply.List.Object
        public var url: String

        public init(data: [Stripe.BillingFeedbackOption], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.BillingFeedbackOption], hasMore: Bool, object: StripeContracts2.Billing.FeedbackOptions.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.FeedbackOptions.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.FeedbackOptions.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.FeedbackOptions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.FeedbackOptions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.Billing.FeedbackOptions.Request.DeactivateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.Billing.FeedbackOptions.Request.DeactivateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
