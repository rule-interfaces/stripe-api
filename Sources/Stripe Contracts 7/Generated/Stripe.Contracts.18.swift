public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stripe_Types
public import Stripe_Types_7

extension StripeContracts7.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discount: Discount.Interface, Sendable {
        public protocol Interface {
            func delete(subscription: String) async throws(Stripe.Failure) -> Stripe.DeletedDiscount
        }
    }
}

extension StripeContracts7.Subscriptions.Discount: HTTP.Interface {}

extension StripeContracts7.Subscriptions.Discount.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/subscriptions"
        \.subscription
        "discount"
    }
}
