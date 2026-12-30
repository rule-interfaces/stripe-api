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

extension StripeContracts7.Sigma {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScheduledQueryRuns: ScheduledQueryRuns.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts7.Sigma.ScheduledQueryRuns.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts7.Sigma.ScheduledQueryRuns.Reply.List
            func get(scheduledQueryRun: String, _ query: StripeContracts7.Sigma.ScheduledQueryRuns.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ScheduledQueryRun
        }
    }
}

extension StripeContracts7.Sigma.ScheduledQueryRuns: HTTP.Interface {}

extension StripeContracts7.Sigma.ScheduledQueryRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sigma/scheduled_query_runs"
        HTTP.Query.form(StripeContracts7.Sigma.ScheduledQueryRuns.Request.ListQuery.self)
    }
}

extension StripeContracts7.Sigma.ScheduledQueryRuns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sigma/scheduled_query_runs"
        \.scheduledQueryRun
        HTTP.Query.form(StripeContracts7.Sigma.ScheduledQueryRuns.Request.GetQuery.self)
    }
}

extension StripeContracts7.Sigma.ScheduledQueryRuns {
    public enum Request {}
}

extension StripeContracts7.Sigma.ScheduledQueryRuns.Request {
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

extension StripeContracts7.Sigma.ScheduledQueryRuns.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts7.Sigma.ScheduledQueryRuns {
    public enum Reply {}
}

extension StripeContracts7.Sigma.ScheduledQueryRuns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.ScheduledQueryRun]
        public var hasMore: Bool
        public let object: StripeContracts7.Sigma.ScheduledQueryRuns.Reply.List.Object
        public var url: String

        public init(data: [Stripe.ScheduledQueryRun], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.ScheduledQueryRun], hasMore: Bool, object: StripeContracts7.Sigma.ScheduledQueryRuns.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts7.Sigma.ScheduledQueryRuns.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts7.Sigma.ScheduledQueryRuns.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
