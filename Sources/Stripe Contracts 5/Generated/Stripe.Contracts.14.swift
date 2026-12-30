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

extension StripeContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mandates: Mandates.Interface, Sendable {
        public protocol Interface {
            func get(mandate: String, _ query: StripeContracts5.Mandates.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.Mandate
        }
    }
}

extension StripeContracts5.Mandates: HTTP.Interface {}

extension StripeContracts5.Mandates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/mandates"
        \.mandate
        HTTP.Query.form(StripeContracts5.Mandates.Request.GetQuery.self)
    }
}

extension StripeContracts5.Mandates {
    public enum Request {}
}

extension StripeContracts5.Mandates.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}
