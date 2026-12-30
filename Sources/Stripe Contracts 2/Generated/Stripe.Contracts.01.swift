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
public import Stripe_Types_7

extension StripeContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            func get(_ query: StripeContracts2.Account.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Account
        }
    }
}

extension StripeContracts2.Account: HTTP.Interface {}

extension StripeContracts2.Account.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/account"
        HTTP.Query.form(StripeContracts2.Account.Request.GetQuery.self)
    }
}

extension StripeContracts2.Account {
    public enum Request {}
}

extension StripeContracts2.Account.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}
