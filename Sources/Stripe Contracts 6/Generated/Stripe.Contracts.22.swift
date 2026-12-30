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

extension StripeContracts6.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EarlyFraudWarnings: EarlyFraudWarnings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts6.Radar.EarlyFraudWarnings.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts6.Radar.EarlyFraudWarnings.Reply.List
            func get(earlyFraudWarning: String, _ query: StripeContracts6.Radar.EarlyFraudWarnings.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.RadarEarlyFraudWarning
        }
    }
}

extension StripeContracts6.Radar.EarlyFraudWarnings: HTTP.Interface {}

extension StripeContracts6.Radar.EarlyFraudWarnings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/radar/early_fraud_warnings"
        HTTP.Query.form(StripeContracts6.Radar.EarlyFraudWarnings.Request.ListQuery.self)
    }
}

extension StripeContracts6.Radar.EarlyFraudWarnings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/radar/early_fraud_warnings"
        \.earlyFraudWarning
        HTTP.Query.form(StripeContracts6.Radar.EarlyFraudWarnings.Request.GetQuery.self)
    }
}

extension StripeContracts6.Radar.EarlyFraudWarnings {
    public enum Request {}
}

extension StripeContracts6.Radar.EarlyFraudWarnings.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var charge: String?
        public var created: StripeContracts6.Radar.EarlyFraudWarnings.Request.ListQuery.Created?
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var paymentIntent: String?
        public var startingAfter: String?

        public init(
            charge: String? = nil,
            created: StripeContracts6.Radar.EarlyFraudWarnings.Request.ListQuery.Created? = nil,
            endingBefore: String? = nil,
            expand: [String]? = nil,
            limit: Int64? = nil,
            paymentIntent: String? = nil,
            startingAfter: String? = nil
        ) {
            self.charge = charge
            self.created = created
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.paymentIntent = paymentIntent
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts6.Radar.EarlyFraudWarnings.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts6.Radar.EarlyFraudWarnings {
    public enum Reply {}
}

extension StripeContracts6.Radar.EarlyFraudWarnings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.RadarEarlyFraudWarning]
        public var hasMore: Bool
        public let object: StripeContracts6.Radar.EarlyFraudWarnings.Reply.List.Object
        public var url: String

        public init(data: [Stripe.RadarEarlyFraudWarning], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.RadarEarlyFraudWarning], hasMore: Bool, object: StripeContracts6.Radar.EarlyFraudWarnings.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts6.Radar.EarlyFraudWarnings.Request.ListQuery.Created {
    public static var fields: Stripe.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Stripe.read(StripeContracts6.Radar.EarlyFraudWarnings.Request.ListQuery.Created.RangeQuerySpecs.fields, node) { return .rangeQuerySpecs(value) }
                if let value = Stripe.read(Int64.fields, node) { return .integer(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .rangeQuerySpecs(let value): try StripeContracts6.Radar.EarlyFraudWarnings.Request.ListQuery.Created.RangeQuerySpecs.fields.serialize(value, into: &node)
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension StripeContracts6.Radar.EarlyFraudWarnings.Request.ListQuery.Created {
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

extension StripeContracts6.Radar.EarlyFraudWarnings.Request.ListQuery {
    public indirect enum Created: Hashable, Sendable, Form.Coded {
        case rangeQuerySpecs(StripeContracts6.Radar.EarlyFraudWarnings.Request.ListQuery.Created.RangeQuerySpecs)
        case integer(Int64)
    }
}

extension StripeContracts6.Radar.EarlyFraudWarnings.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts6.Radar.EarlyFraudWarnings.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
