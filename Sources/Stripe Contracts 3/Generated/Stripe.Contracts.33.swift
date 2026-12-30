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

extension StripeContracts3.Customers.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discount: Discount.Interface, Sendable {
        public protocol Interface {
            func get(customer: String, subscription: String, _ query: StripeContracts3.Customers.Subscriptions.Discount.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Discount
            func delete(customer: String, subscription: String) async throws(Stripe.Failure) -> Stripe.DeletedDiscount
        }
    }
}

extension StripeContracts3.Customers.Subscriptions.Discount: HTTP.Interface {}

extension StripeContracts3.Customers.Subscriptions.Discount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "subscriptions"
        \.subscription
        "discount"
        HTTP.Query.form(StripeContracts3.Customers.Subscriptions.Discount.Request.GetQuery.self)
    }
}

extension StripeContracts3.Customers.Subscriptions.Discount.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/customers"
        \.customer
        "subscriptions"
        \.subscription
        "discount"
    }
}

extension StripeContracts3.Customers.Subscriptions.Discount {
    public enum Request {}
}

extension StripeContracts3.Customers.Subscriptions.Discount.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}
