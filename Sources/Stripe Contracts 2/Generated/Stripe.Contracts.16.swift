public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stripe_Types
public import Stripe_Types_4

extension StripeContracts2.Apps.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Find: Find.Interface, Sendable {
        public protocol Interface {
            func get(_ query: StripeContracts2.Apps.Secrets.Find.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.AppsSecret
        }
    }
}

extension StripeContracts2.Apps.Secrets.Find: HTTP.Interface {}

extension StripeContracts2.Apps.Secrets.Find.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/apps/secrets/find"
        HTTP.Query.form(StripeContracts2.Apps.Secrets.Find.Request.GetQuery.self)
    }
}

extension StripeContracts2.Apps.Secrets.Find {
    public enum Request {}
}

extension StripeContracts2.Apps.Secrets.Find.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: String
        public var scope: StripeContracts2.Apps.Secrets.Find.Request.GetQuery.Scope
        public var expand: [String]?

        public init(name: String, scope: StripeContracts2.Apps.Secrets.Find.Request.GetQuery.Scope, expand: [String]? = nil) {
            self.name = name
            self.scope = scope
            self.expand = expand
        }
    }
}

extension StripeContracts2.Apps.Secrets.Find.Request.GetQuery.Scope.TypeValue {
    public var description: String { rawValue }
}

extension StripeContracts2.Apps.Secrets.Find.Request.GetQuery.Scope {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case user
    }
}

extension StripeContracts2.Apps.Secrets.Find.Request.GetQuery {
    @Form(keys: .snake)
    public struct Scope: Hashable, Sendable, Form.Coded {
        public var type: StripeContracts2.Apps.Secrets.Find.Request.GetQuery.Scope.TypeValue
        public var user: String?

        public init(type: StripeContracts2.Apps.Secrets.Find.Request.GetQuery.Scope.TypeValue, user: String? = nil) {
            self.type = type
            self.user = user
        }
    }
}
