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
public import Stripe_Types_1

extension StripeContracts2.Billing.Meters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventSummaries: EventSummaries.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: StripeContracts2.Billing.Meters.EventSummaries.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts2.Billing.Meters.EventSummaries.Reply.List
        }
    }
}

extension StripeContracts2.Billing.Meters.EventSummaries: HTTP.Interface {}

extension StripeContracts2.Billing.Meters.EventSummaries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/meters"
        \.id
        "event_summaries"
        HTTP.Query.form(StripeContracts2.Billing.Meters.EventSummaries.Request.ListQuery.self)
    }
}

extension StripeContracts2.Billing.Meters.EventSummaries {
    public enum Request {}
}

extension StripeContracts2.Billing.Meters.EventSummaries.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var customer: String
        public var endTime: Int64
        public var startTime: Int64
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var valueGroupingWindow: StripeContracts2.Billing.Meters.EventSummaries.Request.ListQuery.ValueGroupingWindow?

        public init(
            customer: String,
            endTime: Int64,
            startTime: Int64,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            valueGroupingWindow: StripeContracts2.Billing.Meters.EventSummaries.Request.ListQuery.ValueGroupingWindow? = nil
        ) {
            self.customer = customer
            self.endTime = endTime
            self.startTime = startTime
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.valueGroupingWindow = valueGroupingWindow
        }
    }
}

extension StripeContracts2.Billing.Meters.EventSummaries {
    public enum Reply {}
}

extension StripeContracts2.Billing.Meters.EventSummaries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.BillingMeterEventSummary]
        public var hasMore: Bool
        public let object: StripeContracts2.Billing.Meters.EventSummaries.Reply.List.Object
        public var url: String

        public init(data: [Stripe.BillingMeterEventSummary], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.BillingMeterEventSummary], hasMore: Bool, object: StripeContracts2.Billing.Meters.EventSummaries.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts2.Billing.Meters.EventSummaries.Request.ListQuery.ValueGroupingWindow {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.Meters.EventSummaries.Request.ListQuery {
    public enum ValueGroupingWindow: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case hour
    }
}

extension StripeContracts2.Billing.Meters.EventSummaries.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts2.Billing.Meters.EventSummaries.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
