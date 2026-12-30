public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types
public import Stripe_Types_4

extension StripeContracts1.V2.Core {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts1.V2.Core.Events.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts1.V2.Core.Events.Reply.List
            func get(id: String) async throws(Stripe.Failure) -> Stripe.V2CoreEvent
        }
    }
}

extension StripeContracts1.V2.Core.Events: HTTP.Interface {}

extension StripeContracts1.V2.Core.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/events"
        HTTP.Query.form(StripeContracts1.V2.Core.Events.Request.ListQuery.self)
    }
}

extension StripeContracts1.V2.Core.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/core/events"
        \.id
    }
}

extension StripeContracts1.V2.Core.Events {
    public enum Request {}
}

extension StripeContracts1.V2.Core.Events.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts1.V2.Core.Events.Request.ListQuery.Created?
        public var limit: Int64?
        public var objectId: String?
        public var page: String?
        public var types: [String]?

        public init(created: StripeContracts1.V2.Core.Events.Request.ListQuery.Created? = nil, limit: Int64? = nil, objectId: String? = nil, page: String? = nil, types: [String]? = nil) {
            self.created = created
            self.limit = limit
            self.objectId = objectId
            self.page = page
            self.types = types
        }
    }
}

extension StripeContracts1.V2.Core.Events {
    public enum Reply {}
}

extension StripeContracts1.V2.Core.Events.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.V2CoreEvent]
        public var nextPageUrl: String?
        public var previousPageUrl: String?

        public init(data: [Stripe.V2CoreEvent], nextPageUrl: String? = nil, previousPageUrl: String? = nil) {
            self.data = data
            self.nextPageUrl = nextPageUrl
            self.previousPageUrl = previousPageUrl
        }
    }
}

extension StripeContracts1.V2.Core.Events.Request.ListQuery {
    @Form(keys: .snake)
    public struct Created: Hashable, Sendable, Form.Coded {
        public var gt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var gte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            gt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lte: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}
