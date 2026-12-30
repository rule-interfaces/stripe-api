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
public import Stripe_Types_5

extension StripeContracts5.PaymentIntents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AmountDetailsLineItems: AmountDetailsLineItems.Interface, Sendable {
        public protocol Interface {
            func list(
                intent: String,
                _ query: StripeContracts5.PaymentIntents.AmountDetailsLineItems.Request.ListQuery
            ) async throws(Stripe.Failure) -> StripeContracts5.PaymentIntents.AmountDetailsLineItems.Reply.List
        }
    }
}

extension StripeContracts5.PaymentIntents.AmountDetailsLineItems: HTTP.Interface {}

extension StripeContracts5.PaymentIntents.AmountDetailsLineItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_intents"
        \.intent
        "amount_details_line_items"
        HTTP.Query.form(StripeContracts5.PaymentIntents.AmountDetailsLineItems.Request.ListQuery.self)
    }
}

extension StripeContracts5.PaymentIntents.AmountDetailsLineItems {
    public enum Request {}
}

extension StripeContracts5.PaymentIntents.AmountDetailsLineItems.Request {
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

extension StripeContracts5.PaymentIntents.AmountDetailsLineItems {
    public enum Reply {}
}

extension StripeContracts5.PaymentIntents.AmountDetailsLineItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.PaymentIntentAmountDetailsLineItem]
        public var hasMore: Bool
        public let object: StripeContracts5.PaymentIntents.AmountDetailsLineItems.Reply.List.Object
        public var url: String

        public init(data: [Stripe.PaymentIntentAmountDetailsLineItem], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.PaymentIntentAmountDetailsLineItem], hasMore: Bool, object: StripeContracts5.PaymentIntents.AmountDetailsLineItems.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts5.PaymentIntents.AmountDetailsLineItems.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts5.PaymentIntents.AmountDetailsLineItems.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
