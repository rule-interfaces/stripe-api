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

extension StripeContracts3.Charges {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refunds: Refunds.Interface, Sendable {
        public protocol Interface {
            func list(charge: String, _ query: StripeContracts3.Charges.Refunds.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.Charges.Refunds.Reply.List
            func create(
                charge: String,
                _ headers: StripeContracts3.Charges.Refunds.Request.CreateHeaders,
                _ request: StripeContracts3.Charges.Refunds.Request.Create
            ) async throws(Stripe.Failure) -> Stripe.Refund
            func get(charge: String, refund: String, _ query: StripeContracts3.Charges.Refunds.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Refund
            func update(
                charge: String,
                refund: String,
                _ headers: StripeContracts3.Charges.Refunds.Request.UpdateHeaders,
                _ request: StripeContracts3.Charges.Refunds.Request.Update
            ) async throws(Stripe.Failure) -> Stripe.Refund
        }
    }
}

extension StripeContracts3.Charges.Refunds: HTTP.Interface {}

extension StripeContracts3.Charges.Refunds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/charges"
        \.charge
        "refunds"
        HTTP.Query.form(StripeContracts3.Charges.Refunds.Request.ListQuery.self)
    }
}

extension StripeContracts3.Charges.Refunds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/charges"
        \.charge
        "refunds"
        HTTP.Header.record(StripeContracts3.Charges.Refunds.Request.CreateHeaders.self)
        HTTP.Body.form(StripeContracts3.Charges.Refunds.Request.Create.self)
    }
}

extension StripeContracts3.Charges.Refunds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/charges"
        \.charge
        "refunds"
        \.refund
        HTTP.Query.form(StripeContracts3.Charges.Refunds.Request.GetQuery.self)
    }
}

extension StripeContracts3.Charges.Refunds.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/charges"
        \.charge
        "refunds"
        \.refund
        HTTP.Header.record(StripeContracts3.Charges.Refunds.Request.UpdateHeaders.self)
        HTTP.Body.form(StripeContracts3.Charges.Refunds.Request.Update.self)
    }
}

extension StripeContracts3.Charges.Refunds {
    public enum Request {}
}

extension StripeContracts3.Charges.Refunds.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts3.Charges.Refunds.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Refunds.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>?
        public var customer: String?
        public var expand: [String]?
        public var instructionsEmail: String?
        public var metadata: Stripe.Change<[String: String]>?
        public var origin: String?
        public var paymentIntent: String?
        public var reason: StripeContracts3.Charges.Refunds.Request.Create.Reason?
        public var refundApplicationFee: Bool?
        public var reverseTransfer: Bool?

        public init(
            amount: Int64? = nil,
            currency: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            customer: String? = nil,
            expand: [String]? = nil,
            instructionsEmail: String? = nil,
            metadata: Stripe.Change<[String: String]>? = nil,
            origin: String? = nil,
            paymentIntent: String? = nil,
            reason: StripeContracts3.Charges.Refunds.Request.Create.Reason? = nil,
            refundApplicationFee: Bool? = nil,
            reverseTransfer: Bool? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.customer = customer
            self.expand = expand
            self.instructionsEmail = instructionsEmail
            self.metadata = metadata
            self.origin = origin
            self.paymentIntent = paymentIntent
            self.reason = reason
            self.refundApplicationFee = refundApplicationFee
            self.reverseTransfer = reverseTransfer
        }
    }
}

extension StripeContracts3.Charges.Refunds.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Charges.Refunds.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Refunds.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var expand: [String]?
        public var metadata: Stripe.Change<[String: String]>?

        public init(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil) {
            self.expand = expand
            self.metadata = metadata
        }
    }
}

extension StripeContracts3.Charges.Refunds {
    public enum Reply {}
}

extension StripeContracts3.Charges.Refunds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Refund]
        public var hasMore: Bool
        public let object: StripeContracts3.Charges.Refunds.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Refund], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Refund], hasMore: Bool, object: StripeContracts3.Charges.Refunds.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.Charges.Refunds.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.Charges.Refunds.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension StripeContracts3.Charges.Refunds.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Charges.Refunds.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension StripeContracts3.Charges.Refunds.Request.Create.Reason {
    public var description: String { rawValue }
}

extension StripeContracts3.Charges.Refunds.Request.Create {
    public enum Reason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case duplicate
        case fraudulent
        case requestedByCustomer = "requested_by_customer"
    }
}

extension StripeContracts3.Charges.Refunds.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StripeContracts3.Charges.Refunds.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
