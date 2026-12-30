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

extension StripeContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CountrySpecs: CountrySpecs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts3.CountrySpecs.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.CountrySpecs.Reply.List
            func get(country: String, _ query: StripeContracts3.CountrySpecs.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.CountrySpec
        }
    }
}

extension StripeContracts3.CountrySpecs: HTTP.Interface {}

extension StripeContracts3.CountrySpecs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/country_specs"
        HTTP.Query.form(StripeContracts3.CountrySpecs.Request.ListQuery.self)
    }
}

extension StripeContracts3.CountrySpecs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/country_specs"
        \.country
        HTTP.Query.form(StripeContracts3.CountrySpecs.Request.GetQuery.self)
    }
}

extension StripeContracts3.CountrySpecs {
    public enum Request {}
}

extension StripeContracts3.CountrySpecs.Request {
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

extension StripeContracts3.CountrySpecs.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.CountrySpecs {
    public enum Reply {}
}

extension StripeContracts3.CountrySpecs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.CountrySpec]
        public var hasMore: Bool
        public let object: StripeContracts3.CountrySpecs.Reply.List.Object
        public var url: String

        public init(data: [Stripe.CountrySpec], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.CountrySpec], hasMore: Bool, object: StripeContracts3.CountrySpecs.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.CountrySpecs.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.CountrySpecs.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
