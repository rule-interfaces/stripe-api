public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentAttemptRecords: PaymentAttemptRecords.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts5.PaymentAttemptRecords.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts5.PaymentAttemptRecords.Reply.List
            func get(id: String, _ query: StripeContracts5.PaymentAttemptRecords.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.PaymentAttemptRecord
        }
    }
}

extension StripeContracts5.PaymentAttemptRecords: HTTP.Interface {}

extension StripeContracts5.PaymentAttemptRecords.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_attempt_records"
        HTTP.Query.form(StripeContracts5.PaymentAttemptRecords.Request.ListQuery.self)
    }
}

extension StripeContracts5.PaymentAttemptRecords.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_attempt_records"
        \.id
        HTTP.Query.form(StripeContracts5.PaymentAttemptRecords.Request.GetQuery.self)
    }
}

extension StripeContracts5.PaymentAttemptRecords {
    public enum Request {}
}

extension StripeContracts5.PaymentAttemptRecords.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var paymentRecord: String
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(paymentRecord: String, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.paymentRecord = paymentRecord
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts5.PaymentAttemptRecords.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts5.PaymentAttemptRecords {
    public enum Reply {}
}

extension StripeContracts5.PaymentAttemptRecords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PaymentAttemptRecord]
        public var hasMore: Bool
        public let object: StripeContracts5.PaymentAttemptRecords.Reply.List.Object
        public var url: String

        public init(data: [Stripe.PaymentAttemptRecord], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.PaymentAttemptRecord], hasMore: Bool, object: StripeContracts5.PaymentAttemptRecords.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts5.PaymentAttemptRecords.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentAttemptRecords.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
