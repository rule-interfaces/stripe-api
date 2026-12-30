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
public import Stripe_Types_5

extension StripeContracts8.Tax.Associations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Find: Find.Interface, Sendable {
        public protocol Interface {
            func get(_ query: StripeContracts8.Tax.Associations.Find.Request.GetQuery) async throws(Stripe.Failure) -> Stripe.TaxAssociation
        }
    }
}

extension StripeContracts8.Tax.Associations.Find: HTTP.Interface {}

extension StripeContracts8.Tax.Associations.Find.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tax/associations/find"
        HTTP.Query.form(StripeContracts8.Tax.Associations.Find.Request.GetQuery.self)
    }
}

extension StripeContracts8.Tax.Associations.Find {
    public enum Request {}
}

extension StripeContracts8.Tax.Associations.Find.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var paymentIntent: String
        public var expand: [String]?

        public init(paymentIntent: String, expand: [String]? = nil) {
            self.paymentIntent = paymentIntent
            self.expand = expand
        }
    }
}
