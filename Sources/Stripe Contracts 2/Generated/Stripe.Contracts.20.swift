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
public import Stripe_Types_6

extension StripeContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balance: Balance.Interface, Sendable {
        public protocol Interface {
            var history: StripeContracts2.Balance.History { get }
            func get(_ query: StripeContracts2.Balance.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Balance
        }
    }
}

extension StripeContracts2.Balance: HTTP.Interface {}

extension StripeContracts2.Balance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/balance"
        HTTP.Query.form(StripeContracts2.Balance.Request.GetQuery.self)
    }
}

extension StripeContracts2.Balance {
    public enum Request {}
}

extension StripeContracts2.Balance.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}
