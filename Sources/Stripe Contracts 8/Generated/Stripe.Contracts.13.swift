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

extension StripeContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaxCodes: TaxCodes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts8.TaxCodes.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts8.TaxCodes.Reply.List
            func get(id: String, _ query: StripeContracts8.TaxCodes.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TaxCode
        }
    }
}

extension StripeContracts8.TaxCodes: HTTP.Interface {}

extension StripeContracts8.TaxCodes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax_codes"
        HTTP.Query.form(StripeContracts8.TaxCodes.Request.ListQuery.self)
    }
}

extension StripeContracts8.TaxCodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax_codes"
        \.id
        HTTP.Query.form(StripeContracts8.TaxCodes.Request.GetQuery.self)
    }
}

extension StripeContracts8.TaxCodes {
    public enum Request {}
}

extension StripeContracts8.TaxCodes.Request {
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

extension StripeContracts8.TaxCodes.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts8.TaxCodes {
    public enum Reply {}
}

extension StripeContracts8.TaxCodes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TaxCode]
        public var hasMore: Bool
        public let object: StripeContracts8.TaxCodes.Reply.List.Object
        public var url: String

        public init(data: [Stripe.TaxCode], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TaxCode], hasMore: Bool, object: StripeContracts8.TaxCodes.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts8.TaxCodes.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts8.TaxCodes.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
