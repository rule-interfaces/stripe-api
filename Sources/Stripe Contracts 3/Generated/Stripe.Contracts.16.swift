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

extension StripeContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConfirmationTokens: ConfirmationTokens.Interface, Sendable {
        public protocol Interface {
            func get(confirmationToken: String, _ query: StripeContracts3.ConfirmationTokens.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.ConfirmationToken
        }
    }
}

extension StripeContracts3.ConfirmationTokens: HTTP.Interface {}

extension StripeContracts3.ConfirmationTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/confirmation_tokens"
        \.confirmationToken
        HTTP.Query.form(StripeContracts3.ConfirmationTokens.Request.GetQuery.self)
    }
}

extension StripeContracts3.ConfirmationTokens {
    public enum Request {}
}

extension StripeContracts3.ConfirmationTokens.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}
