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
public import Stripe_Types_1

extension StripeContracts2.ApplePay {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts2.ApplePay.Domains.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.ApplePay.Domains.Reply.List
            func create(
                _ headers: StripeContracts2.ApplePay.Domains.Request.CreateHeaders,
                _ request: StripeContracts2.ApplePay.Domains.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.ApplePayDomain
            func get(domain: String, _ query: StripeContracts2.ApplePay.Domains.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ApplePayDomain
            func delete(domain: String) async throws(Stripe.Failure) -> Stripe.DeletedApplePayDomain
        }
    }
}

extension StripeContracts2.ApplePay.Domains: HTTP.Interface {}

extension StripeContracts2.ApplePay.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/apple_pay/domains"
        HTTP.Query.form(StripeContracts2.ApplePay.Domains.Request.ListQuery.self)
    }
}

extension StripeContracts2.ApplePay.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/apple_pay/domains"
        HTTP.Header.record(StripeContracts2.ApplePay.Domains.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts2.ApplePay.Domains.Request.Create.self)
    }
}

extension StripeContracts2.ApplePay.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/apple_pay/domains"
        \.domain
        HTTP.Query.form(StripeContracts2.ApplePay.Domains.Request.GetQuery.self)
    }
}

extension StripeContracts2.ApplePay.Domains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/apple_pay/domains"
        \.domain
    }
}

extension StripeContracts2.ApplePay.Domains {
    public enum Request {}
}

extension StripeContracts2.ApplePay.Domains.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var domainName: String?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(domainName: String? = nil, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.domainName = domainName
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts2.ApplePay.Domains.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts2.ApplePay.Domains.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var domainName: String
        public var expand: [String]?

        public init(domainName: String, expand: [String]? = nil) {
            self.domainName = domainName
            self.expand = expand
        }
    }
}

extension StripeContracts2.ApplePay.Domains.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts2.ApplePay.Domains {
    public enum Reply {}
}

extension StripeContracts2.ApplePay.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.ApplePayDomain]
        public var hasMore: Bool
        public let object: StripeContracts2.ApplePay.Domains.Reply.List.Object
        public var url: String

        public init(data: [Stripe.ApplePayDomain], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.ApplePayDomain], hasMore: Bool, object: StripeContracts2.ApplePay.Domains.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.ApplePay.Domains.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.ApplePay.Domains.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts2.ApplePay.Domains.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts2.ApplePay.Domains.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
