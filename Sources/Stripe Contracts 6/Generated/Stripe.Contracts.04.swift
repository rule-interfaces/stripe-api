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

extension StripeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethodDomains: PaymentMethodDomains.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts6.PaymentMethodDomains.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.PaymentMethodDomains.Reply.List
            func create(
                _ headers: StripeContracts6.PaymentMethodDomains.Request.CreateHeaders,
                _ request: StripeContracts6.PaymentMethodDomains.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.PaymentMethodDomain
            func get(paymentMethodDomain: String, _ query: StripeContracts6.PaymentMethodDomains.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.PaymentMethodDomain
            func update(
                paymentMethodDomain: String,
                _ headers: StripeContracts6.PaymentMethodDomains.Request.UpdateHeaders,
                _ request: StripeContracts6.PaymentMethodDomains.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.PaymentMethodDomain
            func validate(
                paymentMethodDomain: String,
                _ headers: StripeContracts6.PaymentMethodDomains.Request.ValidateHeaders,
                _ request: StripeContracts6.PaymentMethodDomains.Request.Validate
            ) async throws(Stripe.Failure) -> Stripe.PaymentMethodDomain
        }
    }
}

extension StripeContracts6.PaymentMethodDomains: HTTP.Interface {}

extension StripeContracts6.PaymentMethodDomains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_method_domains"
        HTTP.Query.form(StripeContracts6.PaymentMethodDomains.Request.ListQuery.self)
    }
}

extension StripeContracts6.PaymentMethodDomains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_method_domains"
        HTTP.Header.record(StripeContracts6.PaymentMethodDomains.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentMethodDomains.Request.Create.self)
    }
}

extension StripeContracts6.PaymentMethodDomains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_method_domains"
        \.paymentMethodDomain
        HTTP.Query.form(StripeContracts6.PaymentMethodDomains.Request.GetQuery.self)
    }
}

extension StripeContracts6.PaymentMethodDomains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_method_domains"
        \.paymentMethodDomain
        HTTP.Header.record(StripeContracts6.PaymentMethodDomains.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentMethodDomains.Request.Update.self)
    }
}

extension StripeContracts6.PaymentMethodDomains.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_method_domains"
        \.paymentMethodDomain
        "validate"
        HTTP.Header.record(StripeContracts6.PaymentMethodDomains.Request.ValidateHeaders.self)
        HTTP.Body.form(StripeContracts6.PaymentMethodDomains.Request.Validate.self)
    }
}

extension StripeContracts6.PaymentMethodDomains {
    public enum Request {}
}

extension StripeContracts6.PaymentMethodDomains.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var domainName: String?
        public var enabled: Bool?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(domainName: String? = nil, enabled: Bool? = nil, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.domainName = domainName
            self.enabled = enabled
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts6.PaymentMethodDomains.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethodDomains.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var domainName: String
        public var enabled: Bool?
        public var expand: [String]?

        public init(domainName: String, enabled: Bool? = nil, expand: [String]? = nil) {
            self.domainName = domainName
            self.enabled = enabled
            self.expand = expand
        }
    }
}

extension StripeContracts6.PaymentMethodDomains.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.PaymentMethodDomains.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethodDomains.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var enabled: Bool?
        public var expand: [String]?

        public init(enabled: Bool? = nil, expand: [String]? = nil) {
            self.enabled = enabled
            self.expand = expand
        }
    }
}

extension StripeContracts6.PaymentMethodDomains.Request {
    public struct ValidateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethodDomains.Request {
    @Form(keys: .snake)
    public struct Validate: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.PaymentMethodDomains {
    public enum Reply {}
}

extension StripeContracts6.PaymentMethodDomains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PaymentMethodDomain]
        public var hasMore: Bool
        public let object: StripeContracts6.PaymentMethodDomains.Reply.List.Object
        public var url: String

        public init(data: [Stripe.PaymentMethodDomain], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.PaymentMethodDomain], hasMore: Bool, object: StripeContracts6.PaymentMethodDomains.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.PaymentMethodDomains.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.PaymentMethodDomains.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts6.PaymentMethodDomains.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentMethodDomains.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethodDomains.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentMethodDomains.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts6.PaymentMethodDomains.Request.ValidateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts6.PaymentMethodDomains.Request.ValidateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
