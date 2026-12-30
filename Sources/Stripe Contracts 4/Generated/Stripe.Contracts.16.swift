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

extension StripeContracts4.Forwarding {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Requests: Requests.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts4.Forwarding.Requests.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.Forwarding.Requests.Reply.List
            func create(
                _ headers: StripeContracts4.Forwarding.Requests.Request.CreateHeaders,
                _ request: StripeContracts4.Forwarding.Requests.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.ForwardingRequest
            func get(id: String, _ query: StripeContracts4.Forwarding.Requests.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ForwardingRequest
        }
    }
}

extension StripeContracts4.Forwarding.Requests: HTTP.Interface {}

extension StripeContracts4.Forwarding.Requests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/forwarding/requests"
        HTTP.Query.form(StripeContracts4.Forwarding.Requests.Request.ListQuery.self)
    }
}

extension StripeContracts4.Forwarding.Requests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/forwarding/requests"
        HTTP.Header.record(StripeContracts4.Forwarding.Requests.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts4.Forwarding.Requests.Request.Create.self)
    }
}

extension StripeContracts4.Forwarding.Requests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/forwarding/requests"
        \.id
        HTTP.Query.form(StripeContracts4.Forwarding.Requests.Request.GetQuery.self)
    }
}

extension StripeContracts4.Forwarding.Requests {
    public enum Request {}
}

extension StripeContracts4.Forwarding.Requests.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts4.Forwarding.Requests.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(
            created: StripeContracts4.Forwarding.Requests.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil
        ) {
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts4.Forwarding.Requests.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Forwarding.Requests.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var paymentMethod: String
        public var replacements: [StripeContracts4.Forwarding.Requests.Request.Create.Replacements]
        public var url: String
        public var expand: [String]?
        public var metadata: [String: String]?
        public var request: StripeContracts4.Forwarding.Requests.Request.Create.Request?

        public init(
            paymentMethod: String,
            replacements: [StripeContracts4.Forwarding.Requests.Request.Create.Replacements],
            url: String,
            expand: [String]? = nil,
            metadata: [String: String]? = nil,
            request: StripeContracts4.Forwarding.Requests.Request.Create.Request? = nil
        ) {
            self.paymentMethod = paymentMethod
            self.replacements = replacements
            self.url = url
            self.expand = expand
            self.metadata = metadata
            self.request = request
        }
    }
}

extension StripeContracts4.Forwarding.Requests.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Forwarding.Requests {
    public enum Reply {}
}

extension StripeContracts4.Forwarding.Requests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.ForwardingRequest]
        public var hasMore: Bool
        public let object: StripeContracts4.Forwarding.Requests.Reply.List.Object
        public var url: String

        public init(data: [Stripe.ForwardingRequest], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.ForwardingRequest], hasMore: Bool, object: StripeContracts4.Forwarding.Requests.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.Forwarding.Requests.Request.ListQuery {
    @Form(keys: .snake)
    public struct Created: Hashable, Sendable, Form.Coded {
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

extension StripeContracts4.Forwarding.Requests.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.Forwarding.Requests.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts4.Forwarding.Requests.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts4.Forwarding.Requests.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts4.Forwarding.Requests.Request.Create.Replacements {
    public var description: String { rawValue }
}

extension StripeContracts4.Forwarding.Requests.Request.Create.Request {
    @Form(keys: .snake)
    public struct Headers: Hashable, Sendable, Form.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension StripeContracts4.Forwarding.Requests.Request.Create {
    public enum Replacements: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cardCvc = "card_cvc"
        case cardExpiry = "card_expiry"
        case cardNumber = "card_number"
        case cardholderName = "cardholder_name"
        case requestSignature = "request_signature"
    }
}

extension StripeContracts4.Forwarding.Requests.Request.Create {
    @Form(keys: .snake)
    public struct Request: Hashable, Sendable, Form.Coded {
        public var body: String?
        public var headers: [StripeContracts4.Forwarding.Requests.Request.Create.Request.Headers]?

        public init(body: String? = nil, headers: [StripeContracts4.Forwarding.Requests.Request.Create.Request.Headers]? = nil) {
            self.body = body
            self.headers = headers
        }
    }
}
