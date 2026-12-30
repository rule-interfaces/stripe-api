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

extension StripeContracts4.Entitlements {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActiveEntitlements: ActiveEntitlements.Interface, Sendable {
        public protocol Interface {
            func list(_ query: StripeContracts4.Entitlements.ActiveEntitlements.Request.ListQuery) async throws(Stripe.Failure) -> StripeContracts4.Entitlements.ActiveEntitlements.Reply.List
            func get(id: String, _ query: StripeContracts4.Entitlements.ActiveEntitlements.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.EntitlementsActiveEntitlement
        }
    }
}

extension StripeContracts4.Entitlements.ActiveEntitlements: HTTP.Interface {}

extension StripeContracts4.Entitlements.ActiveEntitlements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/entitlements/active_entitlements"
        HTTP.Query.form(StripeContracts4.Entitlements.ActiveEntitlements.Request.ListQuery.self)
    }
}

extension StripeContracts4.Entitlements.ActiveEntitlements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/entitlements/active_entitlements"
        \.id
        HTTP.Query.form(StripeContracts4.Entitlements.ActiveEntitlements.Request.GetQuery.self)
    }
}

extension StripeContracts4.Entitlements.ActiveEntitlements {
    public enum Request {}
}

extension StripeContracts4.Entitlements.ActiveEntitlements.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var customer: String
        public var endingBefore: String?
        public var expand: [String]?
        public var limit: Int64?
        public var startingAfter: String?

        public init(customer: String, endingBefore: String? = nil, expand: [String]? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.customer = customer
            self.endingBefore = endingBefore
            self.expand = expand
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension StripeContracts4.Entitlements.ActiveEntitlements.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}

extension StripeContracts4.Entitlements.ActiveEntitlements {
    public enum Reply {}
}

extension StripeContracts4.Entitlements.ActiveEntitlements.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.EntitlementsActiveEntitlement]
        public var hasMore: Bool
        public let object: StripeContracts4.Entitlements.ActiveEntitlements.Reply.List.Object
        public var url: String

        public init(data: [Stripe.EntitlementsActiveEntitlement], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.EntitlementsActiveEntitlement], hasMore: Bool, object: StripeContracts4.Entitlements.ActiveEntitlements.Reply.List.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension StripeContracts4.Entitlements.ActiveEntitlements.Reply.List.Object {
    public var description: String { rawValue }
}

extension StripeContracts4.Entitlements.ActiveEntitlements.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
