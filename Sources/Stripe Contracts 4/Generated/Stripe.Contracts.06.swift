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
public import Stripe_Types_4

extension StripeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts4.Events.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.Events.Reply.List
            func get(id: String, _ query: StripeContracts4.Events.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Event
        }
    }
}

extension StripeContracts4.Events: HTTP.Interface {}

extension StripeContracts4.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/events"
        HTTP.Query.form(StripeContracts4.Events.Request.ListQuery.self)
    }
}

extension StripeContracts4.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/events"
        \.id
        HTTP.Query.form(StripeContracts4.Events.Request.GetQuery.self)
    }
}

extension StripeContracts4.Events {
    public enum Request {}
}

extension StripeContracts4.Events.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var created: StripeContracts4.Events.Request.ListQuery.Created?
        public var deliverySuccess: Bool?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?
        public var type: String?
        public var types: [String]?

        public init(
            created: StripeContracts4.Events.Request.ListQuery.Created? = nil,
            deliverySuccess: Bool? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            startingAfter: String? = nil,
            type: String? = nil,
            types: [String]? = nil
        ) {
            self.created = created
            self.deliverySuccess = deliverySuccess
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
            self.type = type
            self.types = types
        }
    }
}

extension StripeContracts4.Events.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Events {
    public enum Reply {}
}

extension StripeContracts4.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.Event]
        public var hasMore: Bool
        public let object: StripeContracts4.Events.Reply.List.Object
        public var url: String

        public init(data: [Stripe.Event], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.Event], hasMore: Bool, object: StripeContracts4.Events.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.Events.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts4.Events.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts4.Events.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts4.Events.Request.ListQuery.Created {
    @Form(keys: .snake)
    public struct RangeQuerySpecs: Hashable, Sendable, Form.Coded {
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

extension StripeContracts4.Events.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts4.Events.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts4.Events.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.Events.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
