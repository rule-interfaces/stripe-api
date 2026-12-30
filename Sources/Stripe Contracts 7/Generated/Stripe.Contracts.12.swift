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

extension StripeContracts7.Sources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MandateNotifications: MandateNotifications.Interface, Sendable {
        public protocol Interface {
            func get(
                source: String,
                mandateNotification: String,
                _ query: StripeContracts7.Sources.MandateNotifications.Request.GetQuery
            ) async throws(Stripe.Failure) -> Stripe.SourceMandateNotification
        }
    }
}

extension StripeContracts7.Sources.MandateNotifications: HTTP.Interface {}

extension StripeContracts7.Sources.MandateNotifications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sources"
        \.source
        "mandate_notifications"
        \.mandateNotification
        HTTP.Query.form(StripeContracts7.Sources.MandateNotifications.Request.GetQuery.self)
    }
}

extension StripeContracts7.Sources.MandateNotifications {
    public enum Request {}
}

extension StripeContracts7.Sources.MandateNotifications.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [String]?

        public init(expand: [String]? = nil) {
            self.expand = expand
        }
    }
}
