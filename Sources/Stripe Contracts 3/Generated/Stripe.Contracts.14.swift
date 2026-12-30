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

extension StripeContracts3.Climate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suppliers: Suppliers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts3.Climate.Suppliers.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts3.Climate.Suppliers.Reply.List
            func get(supplier: String, _ query: StripeContracts3.Climate.Suppliers.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ClimateSupplier
        }
    }
}

extension StripeContracts3.Climate.Suppliers: HTTP.Interface {}

extension StripeContracts3.Climate.Suppliers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/climate/suppliers"
        HTTP.Query.form(StripeContracts3.Climate.Suppliers.Request.ListQuery.self)
    }
}

extension StripeContracts3.Climate.Suppliers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/climate/suppliers"
        \.supplier
        HTTP.Query.form(StripeContracts3.Climate.Suppliers.Request.GetQuery.self)
    }
}

extension StripeContracts3.Climate.Suppliers {
    public enum Request {}
}

extension StripeContracts3.Climate.Suppliers.Request {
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

extension StripeContracts3.Climate.Suppliers.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts3.Climate.Suppliers {
    public enum Reply {}
}

extension StripeContracts3.Climate.Suppliers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.ClimateSupplier]
        public var hasMore: Bool
        public let object: StripeContracts3.Climate.Suppliers.Reply.List.Object
        public var url: String

        public init(data: [Stripe.ClimateSupplier], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.ClimateSupplier], hasMore: Bool, object: StripeContracts3.Climate.Suppliers.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts3.Climate.Suppliers.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts3.Climate.Suppliers.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
